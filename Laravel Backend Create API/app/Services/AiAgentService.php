<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class AiAgentService
{
    protected string $apiKey;
    protected string $model;
    protected string $endpoint = 'https://api.anthropic.com/v1/messages';

    public function __construct()
    {
        $this->apiKey = config('services.anthropic.key');
        $this->model  = config('services.anthropic.model');
    }

    /**
     * Send a prompt (with optional history) to Claude, with web search enabled
     * so it can look up anything current instead of only using training data.
     *
     * @param string $message   Latest user prompt
     * @param array  $history   Previous turns: [['role' => 'user'|'agent', 'text' => '...'], ...]
     * @return array            ['reply' => string, 'sources' => array]
     */
    public function ask(string $message, array $history = []): array
    {
        $messages = $this->buildMessages($message, $history);

        $response = Http::withHeaders([
            'x-api-key'         => $this->apiKey,
            'anthropic-version' => '2023-06-01',
            'content-type'      => 'application/json',
        ])->timeout(60)->post($this->endpoint, [
            'model'      => $this->model,
            'max_tokens' => 1500,
            'messages'   => $messages,
            'tools'      => [
                [
                    'type' => 'web_search_20250305',
                    'name' => 'web_search',
                ],
            ],
        ]);

        if ($response->failed()) {
            Log::error('Anthropic API error', ['body' => $response->body()]);
            throw new \Exception('AI service error: ' . $response->status());
        }

        $data = $response->json();

        return $this->extractReply($data);
    }

    /**
     * Convert simple {role, text} history into Anthropic's message format.
     */
    protected function buildMessages(string $message, array $history): array
    {
        $messages = [];

        foreach ($history as $turn) {
            // Skip the last user message; we'll append the fresh one below.
            if (!isset($turn['role'], $turn['text'])) continue;

            $messages[] = [
                'role'    => $turn['role'] === 'user' ? 'user' : 'assistant',
                'content' => $turn['text'],
            ];
        }

        // Ensure the newest user message is present (avoid duplicating if already last item)
        $last = end($messages);
        if (!$last || $last['role'] !== 'user' || $last['content'] !== $message) {
            $messages[] = ['role' => 'user', 'content' => $message];
        }

        return $messages;
    }

    /**
     * Pull the plain text reply and any web sources out of Claude's response.
     */
    protected function extractReply(array $data): array
    {
        $text = '';
        $sources = [];

        foreach ($data['content'] ?? [] as $block) {
            if ($block['type'] === 'text') {
                $text .= $block['text'];
            }

            // Web search results come back as server_tool_use / web_search_tool_result blocks
            if ($block['type'] === 'web_search_tool_result') {
                foreach ($block['content'] ?? [] as $result) {
                    if (isset($result['url'])) {
                        $sources[] = [
                            'title' => $result['title'] ?? $result['url'],
                            'url'   => $result['url'],
                        ];
                    }
                }
            }
        }

        return [
            'reply'   => trim($text) ?: 'No response text returned.',
            'sources' => $sources,
        ];
    }
}