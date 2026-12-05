<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Category;

class CategorySeeder extends Seeder
{
    public function run(): void
    {
        $categories = [
            'Office Furniture',
            'Computer Equipment',
            'Office Machines',
            'Office Appliances',
            'Office Supplies',
            'Safety and Security',
            'Networking Equipment',
        ];

        foreach ($categories as $category) {
            Category::updateOrCreate(
                ['name' => $category]
            );
        }
    }
}