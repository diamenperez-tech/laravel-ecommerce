
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Product | MEGA Furniture</title>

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
            max-width: 680px;
            margin: auto;
            padding: 35px;
            background: #FFFFFF;
            border: 1px solid #E8DFD2;
            border-radius: 10px;
            box-shadow: 0 8px 25px rgba(70, 55, 43, .08);
        }

        .logo {
            font-size: 23px;
            font-weight: bold;
            color: #46372B;
            letter-spacing: 1px;
            margin-bottom: 30px;
        }

        .logo span {
            color: #C5A477;
        }

        h1 {
            color: #46372B;
            margin-bottom: 10px;
            font-size: 28px;
        }

        .subtitle {
            color: #8A7968;
            font-size: 14px;
            margin-bottom: 25px;
            line-height: 1.6;
        }

        label {
            display: block;
            margin: 18px 0 8px;
            font-weight: bold;
            font-size: 14px;
            color: #46372B;
        }

        input, select, textarea {
            width: 100%;
            padding: 13px;
            border: 1px solid #D8C9B5;
            border-radius: 5px;
            font-size: 14px;
            background: #FFFFFF;
            color: #46372B;
            outline: none;
        }

        input:focus, select:focus, textarea:focus {
            border-color: #B08B5B;
            box-shadow: 0 0 0 2px rgba(197, 164, 119, .15);
        }

        textarea {
            min-height: 110px;
            resize: vertical;
            line-height: 1.6;
        }

        input[type="file"] {
            background: #FAF7F2;
            padding: 10px;
        }

        .image-preview {
            background: #FAF7F2;
            border: 1px solid #E8DFD2;
            border-radius: 7px;
            padding: 15px;
            display: inline-block;
            margin-top: 5px;
        }

        img {
            display: block;
            width: 170px;
            height: 140px;
            object-fit: contain;
        }

        .no-image {
            color: #8A7968;
            font-size: 13px;
            margin-top: 5px;
        }

        .error {
            background: #F8E2DF;
            color: #963B32;
            padding: 15px 20px;
            border-radius: 6px;
            margin-bottom: 20px;
            font-size: 13px;
        }

        .error ul {
            padding-left: 20px;
        }

        .button-group {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            margin-top: 25px;
        }

        button, .back {
            display: inline-block;
            padding: 13px 22px;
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
                padding: 22px;
            }

            h1 {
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

    <div class="logo">MEGA <span>Furniture</span></div>

    <h1>Edit Product</h1>

    <p class="subtitle">
        Update the product information below to keep your inventory accurate.
    </p>

    @if ($errors->any())
        <div class="error">
            <strong>Please check the following errors:</strong>
            <ul>
                @foreach ($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    <form action="{{ route('products.update', $product->id) }}"
          method="POST"
          enctype="multipart/form-data">

        @csrf
        @method('PUT')

        <label>Product Name</label>
        <input type="text"
               name="name"
               value="{{ old('name', $product->name) }}"
               required>

        <label>Category</label>
        <select name="category_id" required>
            @foreach ($categories as $category)
                <option value="{{ $category->id }}"
                    {{ old('category_id', $product->category_id) == $category->id ? 'selected' : '' }}>
                    {{ $category->name }}
                </option>
            @endforeach
        </select>

        <label>Description</label>
        <textarea name="description" required>{{ old('description', $product->description) }}</textarea>

        <label>Price (₱)</label>
        <input type="number"
               name="price"
               value="{{ old('price', $product->price) }}"
               min="0"
               step="0.01"
               required>

        <label>Stock</label>
        <input type="number"
               name="stock"
               value="{{ old('stock', $product->stock) }}"
               min="0"
               required>

        <label>Current Image</label>

        @if ($product->image)
            <div class="image-preview">
                @if (str_starts_with($product->image, 'products/'))
                    <img src="{{ asset('storage/' . $product->image) }}" alt="Product Image">
                @else
                    <img src="{{ asset('images/' . $product->image) }}" alt="Product Image">
                @endif
            </div>
        @else
            <p class="no-image">No current image available.</p>
        @endif

        <label>Replace Image (Optional)</label>
        <input type="file"
               name="image"
               accept="image/jpeg,image/png,image/webp">

        <div class="button-group">
            <button type="submit">Update Product</button>

            <a href="{{ route('products.index') }}" class="back">
                Cancel
            </a>
        </div>

    </form>

</div>

<footer>
    © {{ date('Y') }} MEGA Furniture. All Rights Reserved.
</footer>

</body>
</html>
