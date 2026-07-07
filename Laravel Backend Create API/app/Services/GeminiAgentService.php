<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class GeminiAgentService
{
    protected string $apiKey;
    protected string $model;
    protected ProductQueryService $productService;

    public function __construct(ProductQueryService $productService)
    { 
        $this->apiKey = "apiKey write here"; 
        $this->model  = "gemini-2.5-flash";
        $this->productService = $productService;
    }

    protected function endpoint(): string
    {
        return "https://generativelanguage.googleapis.com/v1beta/models/{$this->model}:generateContent";
    }

    /**
     * Tool definition Gemini sees. This tells the model:
     * "you have a function called search_products, here's what it accepts"
     */
    protected function tools(): array
    {
        return [
            [
                'function_declarations' => [
                    [
                        'name' => 'search_products',
                        'description' => 'Search the product catalog by keyword, category, or price range.',
                        'parameters' => [
                            'type' => 'object',
                            'properties' => [
                                'keyword'   => ['type' => 'string', 'description' => 'Product name keyword'],
                                'category'  => ['type' => 'string', 'description' => 'Product category, e.g. Electronics'],
                                'max_price' => ['type' => 'number', 'description' => 'Maximum price filter'],
                                'min_price' => ['type' => 'number', 'description' => 'Minimum price filter'],
                            ],
                        ],
                    ],
                ],
            ],
        ];
    }

    public function ask(string $message, array $history = []): array
    {
        $contents = $this->buildContents($message, $history);
 
        $response = $this->callGemini($contents);
        $candidate = $response['candidates'][0] ?? null;
        $parts = $candidate['content']['parts'] ?? [];

        $functionCall = null;
        foreach ($parts as $part) {
            if (isset($part['functionCall'])) {
                $functionCall = $part['functionCall'];
            }
        }

        // No tool call needed — just return the plain answer
        if (!$functionCall) {
            return ['reply' => $this->extractText($parts), 'used_tool' => false, 'data' => null];
        }

        // Gemini wants to call search_products — run it for real
        $args = $functionCall['args'] ?? [];
        $toolResult = $this->productService->search($args);

        // Append the model's function call + our function result, then ask again for final answer
        $contents[] = [
            'role'  => 'model',
            'parts' => [['functionCall' => $functionCall]],
        ];
        $contents[] = [
            'role'  => 'user',
            'parts' => [[
                'functionResponse' => [
                    'name'     => 'search_products',
                    'response' => ['results' => $toolResult],
                ],
            ]],
        ];

        $finalResponse = $this->callGemini($contents);
        $finalParts = $finalResponse['candidates'][0]['content']['parts'] ?? [];

        return [
            'reply'    => $this->extractText($finalParts),
            'used_tool' => true,
            'data'      => $toolResult,
        ];
    }

    protected function callGemini(array $contents): array
    {
        $response = Http::withHeaders(['Content-Type' => 'application/json'])
            ->timeout(60)
            ->post($this->endpoint() . '?key=' . $this->apiKey, [
                'contents' => $contents,
                'tools'    => $this->tools(),
            ]);

        if ($response->failed()) {
            Log::error('Gemini API error', ['body' => $response->body()]);
            throw new \Exception('AI service error: ' . $response->status());
        }

        return $response->json();
    }

    protected function extractText(array $parts): string
    {
        $text = '';
        foreach ($parts as $part) {
            if (isset($part['text'])) $text .= $part['text'];
        }
        return trim($text) ?: 'No response text returned.';
    }

    protected function buildContents(string $message, array $history): array
    {
        $contents = [];

        foreach ($history as $turn) {
            if (!isset($turn['role'], $turn['text'])) continue;
            $contents[] = [
                'role'  => $turn['role'] === 'user' ? 'user' : 'model',
                'parts' => [['text' => $turn['text']]],
            ];
        }

        $last = end($contents);
        if (!$last || $last['role'] !== 'user' || $last['parts'][0]['text'] !== $message) {
            $contents[] = ['role' => 'user', 'parts' => [['text' => $message]]];
        }

        return $contents;
    }
}