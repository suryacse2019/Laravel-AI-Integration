<?php

namespace App\Services;

use App\Models\Product;

class ProductQueryService
{
    /**
     * Search products with optional filters.
     * This is the actual "tool" the AI agent will call.
     */
    public function search(array $args): array
    {
        $query = Product::query()->where('is_active', true);

        if (!empty($args['keyword'])) {
            $query->where('name', 'like', '%' . $args['keyword'] . '%');
        }

        if (!empty($args['category'])) {
            $query->where('category', 'like', '%' . $args['category'] . '%');
        }

        if (!empty($args['max_price'])) {
            $query->where('price', '<=', $args['max_price']);
        }

        if (!empty($args['min_price'])) {
            $query->where('price', '>=', $args['min_price']);
        }

        $results = $query->limit(10)->get([
            'id', 'name', 'category', 'price', 'stock', 'sku'
        ]);

        return $results->toArray();
    }
}