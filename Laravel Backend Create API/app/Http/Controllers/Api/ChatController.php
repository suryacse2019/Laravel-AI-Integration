<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Services\AiAgentService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class ChatController extends Controller
{
    protected AiAgentService $agent;

    public function __construct(AiAgentService $agent)
    {
        $this->agent = $agent;
    }

    public function send(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'message'         => 'required|string|max:4000',
            'history'         => 'array',
            'history.*.role'  => 'string',
            'history.*.text'  => 'string',
        ]);

        if ($validator->fails()) {
            return response()->json(['error' => $validator->errors()], 422);
        }

        try {
            $result = $this->agent->ask(
                $request->input('message'),
                $request->input('history', [])
            );

            return response()->json([
                'reply'   => $result['reply'],
                'sources' => $result['sources'],
            ]);
        } catch (\Throwable $e) {
            return response()->json([
                'error' => 'Failed to reach AI agent.',
                'detail' => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }
}