
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $product->name }} | MEGA Furniture</title>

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
            padding: 40px 15px;
        }

        .container {
            max-width: 1050px;
            margin: auto;
            padding: 35px;
            background: #FFFFFF;
            border: 1px solid #E8DFD2;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(70, 55, 43, .07);
        }

        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            gap: 15px;
            flex-wrap: wrap;
        }

        .logo {
            font-size: 23px;
            font-weight: bold;
            color: #46372B;
            letter-spacing: 1px;
        }

        .logo span {
            color: #C5A477;
        }

        .top-bar a {
            color: #85643F;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
        }

        .product {
            display: flex;
            gap: 45px;
            flex-wrap: wrap;
            align-items: center;
        }

        .image-box {
            flex: 1;
            min-width: 280px;
            min-height: 350px;
            background: #FAF7F2;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 25px;
        }

        .product img {
            width: 100%;
            max-width: 400px;
            height: 320px;
            object-fit: contain;
        }

        .no-image {
            color: #8A7968;
        }

        .details {
            flex: 1;
            min-width: 250px;
        }

        .category {
            display: inline-block;
            background: #F1E6D6;
            color: #85643F;
            padding: 7px 12px;
            border-radius: 4px;
            font-size: 12px;
            margin-bottom: 15px;
        }

        h1 {
            color: #46372B;
            font-size: 30px;
            line-height: 1.3;
            margin-bottom: 18px;
        }

        .description {
            color: #8A7968;
            font-size: 15px;
            line-height: 1.8;
            margin-bottom: 22px;
        }

        .price {
            color: #9A713F;
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 12px;
        }

        .stock {
            color: #58764D;
            font-size: 14px;
            margin-bottom: 15px;
        }

        .divider {
            border: none;
            border-top: 1px solid #E8DFD2;
            margin: 20px 0;
        }

        .button-group {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        button, .back {
            display: inline-block;
            margin-top: 10px;
            padding: 13px 20px;
            border: none;
            border-radius: 5px;
            background: #46372B;
            color: white;
            text-decoration: none;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
            transition: .2s;
        }

        button:hover {
            background: #72583F;
        }

        .back {
            background: #C5A477;
            color: #46372B;
        }

        .back:hover {
            background: #B08B5B;
            color: white;
        }

        footer {
            text-align: center;
            color: #8A7968;
            font-size: 12px;
            margin-top: 25px;
        }

        @media (max-width: 600px) {
            body {
                padding: 20px 12px;
            }

            .container {
                padding: 20px;
            }

            .product {
                gap: 25px;
            }

            .image-box {
                min-width: 100%;
                min-height: 250px;
            }

            .product img {
                height: 230px;
            }

            h1 {
                font-size: 24px;
            }

            .price {
                font-size: 24px;
            }

            .button-group {
                flex-direction: column;
            }

            .button-group button,
            .button-group .back {
                width: 100%;
                text-align: center;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <div class="top-bar">
        <div class="logo">MEGA <span>Furniture</span></div>

        <a href="{{ route('products.index') }}">
            Back to Products
        </a>
    </div>

    <div class="product">

        <div class="image-box">
            @if ($product->image)
                @if (str_starts_with($product->image, 'products/'))
                    <img
                        src="{{ asset('storage/' . $product->image) }}"
                        alt="{{ $product->name }}"
                    >
                @else
                    <img
                        src="{{ asset('images/' . $product->image) }}"
                        alt="{{ $product->name }}"
                    >
                @endif
            @else
                <p class="no-image">No image available.</p>
            @endif
        </div>

        <div class="details">

            <span class="category">
                {{ $product->category->name ?? 'Uncategorized' }}
            </span>

            <h1>{{ $product->name }}</h1>

            <p class="description">
                {{ $product->description }}
            </p>

            <hr class="divider">

            <p class="price">
                ₱{{ number_format($product->price, 2) }}
            </p>

            <p class="stock">
                Stock Available: {{ $product->stock }}
            </p>

            <div class="button-group">

                <form action="{{ route('cart.add', $product->id) }}" method="POST">
                    @csrf

                    <button type="submit">
                        Add to Cart
                    </button>
                </form>

                <a href="{{ route('products.index') }}" class="back">
                    Back to Products
                </a>

            </div>

        </div>

    </div>

</div>

<footer>
    © {{ date('Y') }} MEGA Furniture. All Rights Reserved.
</footer>

</body>
</html>
