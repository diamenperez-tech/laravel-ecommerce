
<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\CartController;

// PRODUCT ROUTES
Route::get('/', function () {
    return redirect()->route('products.index');
});

Route::resource('products', ProductController::class);

// CART ROUTES
Route::post('/cart/add/{id}', [CartController::class, 'add'])
    ->name('cart.add');

Route::get('/cart', [CartController::class, 'index'])
    ->name('cart.index');

Route::post('/cart/update/{id}', [CartController::class, 'update'])
    ->name('cart.update');

Route::post('/cart/remove/{id}', [CartController::class, 'remove'])
    ->name('cart.remove');
