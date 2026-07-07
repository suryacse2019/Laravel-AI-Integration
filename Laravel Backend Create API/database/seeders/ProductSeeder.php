<?php

namespace Database\Seeders;

use App\Models\Product;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class ProductSeeder extends Seeder
{
    public function run(): void
    {
        $products = [
            ['name' => 'Wireless Mouse',            'category' => 'Electronics', 'price' => 799.00,  'stock' => 120],
            ['name' => 'Mechanical Keyboard',        'category' => 'Electronics', 'price' => 2499.00, 'stock' => 60],
            ['name' => 'USB-C Charging Cable',       'category' => 'Electronics', 'price' => 249.00,  'stock' => 300],
            ['name' => '27-inch 4K Monitor',         'category' => 'Electronics', 'price' => 18999.00,'stock' => 25],
            ['name' => 'Bluetooth Headphones',       'category' => 'Electronics', 'price' => 3499.00, 'stock' => 80],
            ['name' => 'Laptop Stand',               'category' => 'Accessories', 'price' => 999.00,  'stock' => 150],
            ['name' => 'Webcam 1080p',               'category' => 'Electronics', 'price' => 1899.00, 'stock' => 45],
            ['name' => 'Portable SSD 1TB',           'category' => 'Storage',     'price' => 6999.00, 'stock' => 40],
            ['name' => 'Smartphone Tripod',          'category' => 'Accessories', 'price' => 599.00,  'stock' => 200],
            ['name' => 'Gaming Chair',               'category' => 'Furniture',   'price' => 12999.00,'stock' => 15],
            ['name' => 'Office Desk Lamp',           'category' => 'Furniture',   'price' => 899.00,  'stock' => 90],
            ['name' => 'Notebook Cooling Pad',       'category' => 'Accessories', 'price' => 1299.00, 'stock' => 70],
            ['name' => 'Wireless Charger Pad',       'category' => 'Electronics', 'price' => 1199.00, 'stock' => 110],
            ['name' => 'Smart Watch',                'category' => 'Wearables',   'price' => 5999.00, 'stock' => 55],
            ['name' => 'Fitness Tracker Band',       'category' => 'Wearables',   'price' => 1999.00, 'stock' => 130],
            ['name' => 'External Hard Drive 2TB',    'category' => 'Storage',     'price' => 5499.00, 'stock' => 35],
            ['name' => 'Portable Bluetooth Speaker', 'category' => 'Electronics', 'price' => 2999.00, 'stock' => 65],
            ['name' => 'Ergonomic Office Chair',     'category' => 'Furniture',   'price' => 15999.00,'stock' => 20],
            ['name' => 'HDMI Cable 2m',              'category' => 'Accessories', 'price' => 349.00,  'stock' => 250],
            ['name' => 'Laptop Backpack',            'category' => 'Accessories', 'price' => 1799.00, 'stock' => 100],
        ];

        foreach ($products as $index => $product) {
            Product::create([
                'name'        => $product['name'],
                'slug'        => Str::slug($product['name']),
                'description' => 'High quality ' . strtolower($product['name']) . ' for everyday use.',
                'category'    => $product['category'],
                'price'       => $product['price'],
                'stock'       => $product['stock'],
                'sku'         => 'SKU-' . str_pad($index + 1, 5, '0', STR_PAD_LEFT),
                'image'       => null,
                'is_active'   => true,
            ]);
        }
    }
}