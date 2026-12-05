
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Cart | MEGA Furniture</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #F3EDE3;
            color: #46372B;
        }

        header {
            background: #FFFFFF;
            padding: 20px 8%;
            border-bottom: 1px solid #E5D9C8;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
        }

        .logo {
            font-size: 25px;
            font-weight: bold;
            color: #46372B;
            letter-spacing: 1px;
        }

        .logo span {
            color: #C5A477;
        }

        header a {
            color: #85643F;
            text-decoration: none;
            font-weight: bold;
            font-size: 14px;
        }

        header a:hover {
            color: #46372B;
        }

        .container {
            padding: 45px 8%;
            min-height: 70vh;
        }

        h1 {
            margin-bottom: 25px;
            color: #46372B;
            font-size: 30px;
        }

        .cart-item {
            display: flex;
            align-items: center;
            gap: 20px;
            background: #FFFFFF;
            padding: 22px;
            margin-bottom: 15px;
            border: 1px solid #E8DFD2;
            border-radius: 9px;
            transition: .2s;
        }

        .cart-item:hover {
            box-shadow: 0 8px 20px rgba(70, 55, 43, .08);
        }

        .cart-item img {
            width: 110px;
            height: 110px;
            object-fit: contain;
            background: #FAF7F2;
            padding: 8px;
            border-radius: 6px;
        }

        .item-info {
            flex: 1;
        }

        .item-info h3 {
            margin-bottom: 10px;
            color: #46372B;
            font-size: 18px;
        }

        .item-info p {
            color: #8A7968;
            margin-top: 7px;
            font-size: 14px;
        }

        .subtotal {
            font-weight: bold;
            color: #9A713F !important;
            font-size: 16px !important;
        }

        .quantity-form {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: 12px;
            flex-wrap: wrap;
        }

        .quantity-form label {
            font-size: 14px;
            color: #46372B;
        }

        .quantity-form input {
            width: 70px;
            padding: 9px;
            text-align: center;
            border: 1px solid #D8C9B5;
            border-radius: 5px;
            outline: none;
        }

        .quantity-form input:focus {
            border-color: #B08B5B;
        }

        .quantity-form button {
            background: #46372B;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }

        .quantity-form button:hover {
            background: #72583F;
        }

        .remove-button {
            background: #A94438;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 12px;
            font-weight: bold;
        }

        .remove-button:hover {
            background: #85352D;
        }

        .summary {
            background: #FFFFFF;
            padding: 28px;
            border: 1px solid #E8DFD2;
            border-radius: 9px;
            margin-top: 25px;
            text-align: right;
        }

        .summary h2 {
            color: #9A713F;
            margin-bottom: 12px;
            font-size: 25px;
        }

        .summary p {
            color: #8A7968;
            font-size: 14px;
        }

        .back-button {
            display: inline-block;
            margin-top: 20px;
            padding: 13px 21px;
            background: #46372B;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            font-size: 14px;
            transition: .2s;
        }

        .back-button:hover {
            background: #72583F;
        }

        .empty {
            background: #FFFFFF;
            padding: 45px 25px;
            border: 1px solid #E8DFD2;
            border-radius: 9px;
            text-align: center;
            color: #8A7968;
        }

        .empty h2 {
            color: #46372B;
            margin-bottom: 10px;
        }

        .success-message {
            background: #E5EFDF;
            color: #42613B;
            padding: 14px 18px;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        .error-message {
            background: #F8E2DF;
            color: #963B32;
            padding: 14px 18px;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        footer {
            background: #46372B;
            color: #E8DCCB;
            text-align: center;
            padding: 25px;
            margin-top: 40px;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            header {
                padding: 18px 5%;
            }

            .logo {
                font-size: 21px;
            }

            .container {
                padding: 30px 5%;
            }

            h1 {
                font-size: 25px;
            }

            .cart-item {
                flex-wrap: wrap;
                gap: 12px;
                padding: 15px;
            }

            .cart-item img {
                width: 85px;
                height: 85px;
            }

            .item-info {
                min-width: 180px;
            }

            .item-info h3 {
                font-size: 15px;
            }

            .summary {
                padding: 20px;
            }

            .summary h2 {
                font-size: 21px;
            }
        }
    </style>
</head>

<body>

    <header>
        <div class="logo">MEGA <span>Furniture</span></div>
        <a href="{{ route('products.index') }}">Continue Shopping</a>
    </header>

    <div class="container">

        <h1>My Shopping Cart</h1>

        @if (session('success'))
            <div class="success-message">
                {{ session('success') }}
            </div>
        @endif

        @if (session('error'))
            <div class="error-message">
                {{ session('error') }}
            </div>
        @endif

        @if (count($cart) > 0)

            @foreach ($cart as $id => $item)

                <div class="cart-item">

                    @if (!empty($item['image']))
                        @if (str_starts_with($item['image'], 'products/'))
                            <img
                                src="{{ asset('storage/' . $item['image']) }}"
                                alt="{{ $item['name'] }}"
                            >
                        @else
                            <img
                                src="{{ asset('images/' . $item['image']) }}"
                                alt="{{ $item['name'] }}"
                            >
                        @endif
                    @else
                        <p>No Image Available</p>
                    @endif

                    <div class="item-info">

                        <h3>{{ $item['name'] }}</h3>

                        <p>
                            Price: ₱{{ number_format($item['price'], 2) }}
                        </p>

                        <form
                            action="{{ route('cart.update', $id) }}"
                            method="POST"
                            class="quantity-form"
                        >
                            @csrf

                            <label>Quantity:</label>

                            <input
                                type="number"
                                name="quantity"
                                value="{{ $item['quantity'] }}"
                                min="1"
                                required
                            >

                            <button type="submit">Update</button>
                        </form>

                        <p class="subtotal">
                            Subtotal:
                            ₱{{ number_format($item['price'] * $item['quantity'], 2) }}
                        </p>

                        <form
                            action="{{ route('cart.remove', $id) }}"
                            method="POST"
                            onsubmit="return confirm('Remove this product from your cart?')"
                        >
                            @csrf

                            <button type="submit" class="remove-button">
                                Remove Product
                            </button>
                        </form>

                    </div>

                </div>

            @endforeach

            <div class="summary">

                <h2>
                    Total: ₱{{ number_format($total, 2) }}
                </h2>

                <p>{{ count($cart) }} different product(s) in your cart</p>

            </div>

        @else

            <div class="empty">
                <h2>Your cart is empty.</h2>
                <p>Add some products to get started!</p>
            </div>

        @endif

        <a href="{{ route('products.index') }}" class="back-button">
            Continue Shopping
        </a>

    </div>

    <footer>
        © {{ date('Y') }} MEGA Furniture. All Rights Reserved.
    </footer>

</body>
</html>
