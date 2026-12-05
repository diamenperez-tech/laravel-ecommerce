<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Product;
use App\Models\Category;
use Illuminate\Support\Facades\File;

class ProductSeeder extends Seeder
{
    public function run(): void
    {
        // Remove old clothing sample products
        Product::whereIn('name', [
            'Oversized T-Shirt',
            'Baggy Jeans',
            'Oversized Hoodie',
        ])->delete();

        $images = File::files(public_path('images'));

        $priceDefaults = [
            'Office Furniture' => 3500,
            'Computer Equipment' => 2500,
            'Office Machines' => 3000,
            'Office Appliances' => 1800,
            'Office Supplies' => 350,
            'Safety and Security' => 1500,
            'Networking Equipment' => 1800,
        ];

        foreach ($images as $file) {

            $extension = strtolower($file->getExtension());

            if (!in_array($extension, ['jpg', 'jpeg', 'png', 'webp'])) {
                continue;
            }

            $image = $file->getFilename();
            $name = pathinfo($image, PATHINFO_FILENAME);
            $lowerName = strtolower($name);

            // Determine product category
            if (preg_match('/chair|desk|table|bookshelf|cabinet|sofa|coat rack|workstation|footrest|pedestal/i', $name)) {
                $categoryName = 'Office Furniture';

            } elseif (preg_match('/router|network switch|cable management/i', $name)) {
                $categoryName = 'Networking Equipment';

            } elseif (preg_match('/cctv|fire extinguisher|first aid|emergency light|safe box|biometric/i', $name)) {
                $categoryName = 'Safety and Security';

            } elseif (preg_match('/printer|photocopier|shredder|binding machine|scanner|fax machine|laminating|stapler|barcode|cash counting|paper puncher|calculator/i', $name)) {
                $categoryName = 'Office Machines';

            } elseif (preg_match('/fan|air purifier|coffee maker|kettle|hand dryer|microwave|refrigerator|air conditioner|dehumidifier|water dispenser|ceiling light/i', $name)) {
                $categoryName = 'Office Appliances';

            } elseif (preg_match('/computer|laptop|monitor|mouse|keyboard|speaker|webcam|headset|projector|hard drive|flash drive|ups/i', $name)) {
                $categoryName = 'Computer Equipment';

            } else {
                $categoryName = 'Office Supplies';
            }

            $category = Category::where('name', $categoryName)->firstOrFail();

            // Keep existing prices and stock when updating
            $product = Product::firstOrNew([
                'name' => $name,
            ]);

            if (!$product->exists) {
                $product->price = $priceDefaults[$categoryName];
                $product->stock = 10;
            }

            $product->category_id = $category->id;
            $product->description = $name;
            $product->image = $image;

            $product->save();
        }
    }
}
