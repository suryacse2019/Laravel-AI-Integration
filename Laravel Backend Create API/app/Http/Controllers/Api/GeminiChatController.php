<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\AgentConversation;
use App\Models\AgentConversationMessage;
use App\Services\GeminiAgentService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Str;

class GeminiChatController extends Controller
{
    protected GeminiAgentService $agent;

    public function __construct(GeminiAgentService $agent)
    {
        $this->agent = $agent;
    }

    public function send(Request $request)
    {
        $request->validate([
            'message'         => 'required|string|max:4000',
            'conversation_id' => 'nullable|integer|exists:agent_conversations,id',
        ]);

        $userId = 1;

        $conversation = $request->filled('conversation_id')
            ? AgentConversation::where('user_id', $userId)->findOrFail($request->conversation_id)
            : AgentConversation::create([
                'user_id' => $userId,
                'title'   => Str::limit($request->input('message'), 50),
            ]);

        // Rebuild history from DB for the AI prompt
        $history = $conversation->messages()
            ->get(['role', 'content'])
            ->map(fn ($m) => ['role' => $m->role, 'text' => $m->content])
            ->toArray();

        // Save the user's message
        AgentConversationMessage::create([
            'conversation_id' => $conversation->id,
            'user_id'         => $userId,
            'role'            => 'user',
            'content'         => $request->input('message'),
        ]);

        try {
            $result = $this->agent->ask($request->input('message'), $history);

            // Save the agent's reply
            AgentConversationMessage::create([
                'conversation_id' => $conversation->id,
                'user_id'         => $userId,
                'agent'           => config('services.gemini.model'),
                'role'            => 'agent',
                'content'         => $result['reply'],
                'tool_calls'      => $result['used_tool'] ? ['name' => $result['function_name'] ?? null] : null,
                'tool_results'    => $result['data'],
                'usage'           => $result['usage'] ?? null,
            ]);

            return response()->json([
                'conversation_id' => $conversation->id,
                'reply'           => $result['reply'],
                'used_tool'       => $result['used_tool'],
                'data'            => $result['data'],
            ]);
        } catch (\Throwable $e) {
            return response()->json([
                'error'  => 'Failed to reach AI agent.',
                'detail' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    public function index(Request $request)
    {
        $conversations = AgentConversation::where('user_id', Auth::id())
            ->latest()
            ->get(['id', 'title', 'created_at']);

        return response()->json($conversations);
    }

    public function show(Request $request, int $id)
    {
        $conversation = AgentConversation::where('user_id', Auth::id())
            ->with('messages')
            ->findOrFail($id);

        return response()->json($conversation);
    }
}