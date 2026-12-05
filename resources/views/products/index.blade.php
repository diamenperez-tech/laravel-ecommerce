
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MEGA Furniture | Modern Office Furniture</title>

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
            border-bottom: 1px solid #E5D9C8;
            padding: 20px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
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

        .header-actions {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .header-text {
            color: #8A7968;
            font-size: 14px;
        }

        .header-btn {
            padding: 12px 18px;
            border-radius: 5px;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
            color: white;
            background: #46372B;
            transition: .2s;
        }

        .header-btn:hover {
            background: #8A6846;
        }

        .hero {
            background: linear-gradient(110deg, #46372B, #72583F);
            color: white;
            padding: 75px 8%;
        }

        .hero h1 {
            font-size: 40px;
            max-width: 650px;
            line-height: 1.2;
            margin-bottom: 15px;
        }

        .hero p {
            color: #E8DCCB;
            line-height: 1.7;
            font-size: 15px;
            max-width: 600px;
        }

        .hero-line {
            width: 65px;
            height: 4px;
            background: #C5A477;
            margin-bottom: 22px;
        }

        .container {
            padding: 45px 8%;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            gap: 15px;
            flex-wrap: wrap;
        }

        .section-header h2 {
            font-size: 27px;
            color: #46372B;
        }

        .product-count {
            color: #8A7968;
            font-size: 14px;
        }

        .filter-bar {
            display: flex;
            gap: 12px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }

        .filter-bar input,
        .filter-bar select {
            padding: 13px 15px;
            border: 1px solid #D8C9B5;
            border-radius: 5px;
            font-size: 14px;
            background: #FFFFFF;
            color: #46372B;
            outline: none;
        }

        .filter-bar input:focus,
        .filter-bar select:focus {
            border-color: #B08B5B;
        }

        .filter-bar input {
            flex: 1;
            min-width: 200px;
        }

        .filter-bar select {
            min-width: 190px;
        }

        .filter-bar button,
        .filter-bar a {
            padding: 13px 20px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
        }

        .filter-bar button {
            background: #46372B;
            color: white;
        }

        .filter-bar button:hover {
            background: #8A6846;
        }

        .filter-bar a {
            background: #E5D9C8;
            color: #46372B;
        }

        .products {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 24px;
        }

        .card {
            background: #FFFFFF;
            border: 1px solid #E8DFD2;
            border-radius: 9px;
            overflow: hidden;
            transition: .25s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(70, 55, 43, .12);
        }

        .image-container {
            height: 210px;
            background: #FAF7F2;
            padding: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .card img {
            width: 100%;
            height: 100%;
            object-fit: contain;
        }

        .details {
            padding: 18px;
            border-top: 1px solid #F0E9DF;
        }

        .category {
            display: inline-block;
            background: #F1E6D6;
            color: #85643F;
            padding: 5px 9px;
            border-radius: 4px;
            font-size: 11px;
            margin-bottom: 12px;
        }

        .details h3 {
            font-size: 16px;
            line-height: 1.4;
            min-height: 44px;
            margin-bottom: 12px;
            color: #46372B;
        }

        .price {
            color: #9A713F;
            font-size: 21px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .stock {
            font-size: 13px;
            color: #8A7968;
        }

        .action-buttons {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 8px;
            margin-top: 15px;
        }

        .action-buttons a {
            text-align: center;
            padding: 10px 5px;
            border-radius: 5px;
            text-decoration: none;
            color: white;
            font-size: 12px;
            font-weight: bold;
            transition: .2s;
        }

        .view-btn {
            background: #46372B;
        }

        .view-btn:hover {
            background: #72583F;
        }

        .edit-btn {
            background: #B08B5B;
        }

        .edit-btn:hover {
            background: #947044;
        }

        .delete-btn {
            background: #A94438;
            width: 100%;
            padding: 10px;
            border: none;
            border-radius: 5px;
            color: white;
            cursor: pointer;
            font-weight: bold;
            margin-top: 8px;
        }

        .delete-btn:hover {
            background: #85352D;
        }

        .add-cart {
            width: 100%;
            margin-top: 10px;
            padding: 12px;
            background: #C5A477;
            color: #46372B;
            border: none;
            border-radius: 5px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            transition: .2s;
        }

        .add-cart:hover {
            background: #B08B5B;
            color: white;
        }

        .empty {
            color: #8A7968;
            padding: 30px;
            background: white;
            border-radius: 8px;
        }

        .success-message {
            background: #E5EFDF;
            color: #42613B;
            padding: 14px 18px;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        /* SMALL PAGINATION */
        .pagination {
            margin-top: 30px;
            display: flex;
            justify-content: center;
            font-size: 12px;
        }

        .pagination nav {
            display: flex;
            justify-content: center;
        }

        .pagination nav div {
            font-size: 12px;
        }

        .pagination nav div:first-child {
            display: none;
        }

        .pagination nav div:last-child {
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .pagination a,
        .pagination span {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 30px;
            height: 30px;
            padding: 5px 9px !important;
            font-size: 12px !important;
            border-radius: 5px;
        }

        .pagination a {
            color: #46372B !important;
            background: #FFFFFF;
        }

        .pagination span[aria-current="page"] span {
            background: #46372B !important;
            color: #FFFFFF !important;
        }

        .pagination svg {
            width: 14px !important;
            height: 14px !important;
        }

        footer {
            background: #46372B;
            color: #E8DCCB;
            text-align: center;
            padding: 25px;
            margin-top: 30px;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            header {
                padding: 18px 5%;
            }

            .header-actions {
                width: 100%;
            }

            .hero {
                padding: 45px 5%;
            }

            .hero h1 {
                font-size: 29px;
            }

            .container {
                padding: 30px 5%;
            }

            .products {
                grid-template-columns: repeat(2, minmax(0, 1fr));
                gap: 12px;
            }

            .image-container {
                height: 150px;
            }

            .details {
                padding: 12px;
            }

            .details h3 {
                font-size: 14px;
            }

            .price {
                font-size: 17px;
            }

            .filter-bar input,
            .filter-bar select,
            .filter-bar button,
            .filter-bar a {
                width: 100%;
            }

            .pagination a,
            .pagination span {
                min-width: 27px;
                height: 27px;
                padding: 4px 7px !important;
            }
        }
    </style>
</head>

<body>

<header>
    <div class="logo">MEGA<span>Furniture</span></div>

    <div class="header-actions">

        <a href="{{ route('products.create') }}" class="header-btn">
            + Add Product
        </a>

        <a href="{{ route('cart.index') }}" class="header-btn">
            My Cart ({{ count(session('cart', [])) }})
        </a>
    </div>
</header>

<section class="hero">
    <div class="hero-line"></div>
    <h1>Quality Furniture for Every Workspace.</h1>
    <p>
        Discover stylish and functional office furniture,
        equipment, and essentials designed to make your
        workplace comfortable and productive.
    </p>
</section>

<div class="container">

    <div class="section-header">
        <h2>Our Products</h2>

        <p class="product-count">
            {{ $products->total() }} Products Available
        </p>
    </div>

    @if (session('success'))
        <div class="success-message">
            {{ session('success') }}
        </div>
    @endif

    <form action="{{ route('products.index') }}" method="GET" class="filter-bar">

        <input
            type="text"
            name="search"
            placeholder="Search products..."
            value="{{ request('search') }}"
        >

        <select name="category">
            <option value="">All Categories</option>

            @foreach ($categories as $category)
                <option
                    value="{{ $category->id }}"
                    {{ request('category') == $category->id ? 'selected' : '' }}
                >
                    {{ $category->name }}
                </option>
            @endforeach
        </select>

        <button type="submit">Search</button>

        <a href="{{ route('products.index') }}">Reset</a>

    </form>

    <div class="products">

        @forelse ($products as $product)

            <div class="card">

                <div class="image-container">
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
                        <p>No Image Available</p>
                    @endif
                </div>

                <div class="details">

                    <span class="category">
                        {{ $product->category->name ?? 'Uncategorized' }}
                    </span>

                    <h3>{{ $product->name }}</h3>

                    <p class="price">
                        ₱{{ number_format($product->price, 2) }}
                    </p>

                    <p class="stock">
                        Stock: {{ $product->stock }}
                    </p>

                    <div class="action-buttons">

                        <a href="{{ route('products.show', $product->id) }}"
                           class="view-btn">
                            View Details
                        </a>

                        <a href="{{ route('products.edit', $product->id) }}"
                           class="edit-btn">
                            Edit
                        </a>

                    </div>

                    <form action="{{ route('products.destroy', $product->id) }}"
                          method="POST"
                          onsubmit="return confirm('Are you sure you want to delete this product?')">

                        @csrf
                        @method('DELETE')

                        <button type="submit" class="delete-btn">
                            Delete Product
                        </button>

                    </form>

                    <form action="{{ route('cart.add', $product->id) }}"
                          method="POST">

                        @csrf

                        <button type="submit" class="add-cart">
                            Add to Cart
                        </button>

                    </form>

                </div>

            </div>

        @empty

            <p class="empty">No products available.</p>

        @endforelse

    </div>

    <div class="pagination">
        {{ $products->links() }}
    </div>

</div>

<footer>
    © {{ date('Y') }} MEGA Furniture. All Rights Reserved.
</footer>

</body>
</html>
