@extends('layouts.app')

@section('content')
    <div class="flex flex-col gap-4 p-6">
        {{-- Навігація (Breadcrumbs) --}}
        <nav aria-label="Breadcrumb" class="flex gap-2 text-sm">
            <a href="{{ route('product.index') }}" class="hover:text-blue-600 transition-colors">Main</a>
            <span aria-hidden="true">/</span>
            <a href="{{ route('category.show', $product->category) }}"
               class="hover:text-blue-600 transition-colors">{{ $product->category->name }}</a>
            <span aria-hidden="true">/</span>
            <span class="text-gray-600 font-medium" aria-current="page">{{ $product->name }}</span>
        </nav>

        <div class="flex gap-8">
            <div class="flex flex-col gap-4">
                <div id="img-cart" class="flex gap-12">
                    <div id="img" class="flex flex-col gap-2">
                        {{-- Картинка товару --}}
                        <img class="border-2 p-8 rounded-xl" src="{{ asset($product->getImage()) }}" alt="{{ $product->name }}">
                        <h1 class="text-4xl bold">{{ $product->name }}</h1>
                    </div>
                </div>
            </div>

            <div class="flex flex-col mx-auto gap-8 p-8">
                <div>
                    <p class="font-bold text-2xl">Опис:</p>
                    <p>{{ $product->description }}</p>
                </div>
                <div>
                    <p class="font-bold text-2xl">
                        Price: {{ $product->price }} грн
                    </p>
                </div>
                <div>
                    <p class="font-bold text-2xl">
                        Stock: {{ $product->stock }} шт.
                    </p>
                </div>

                {{-- ВИПРАВЛЕНА ФОРМА КОШИКА --}}
                <div id="cart" class="flex w-full justify-center">
                    <form action="{{ route('cart.add') }}" method="POST">
                        @csrf
                        {{-- Передаємо ID товару та кількість (за замовчуванням 1) --}}
                        <input type="hidden" name="product_id" value="{{ $product->id }}">
                        <input type="hidden" name="quantity" value="1">

                        <button type="submit"
                                class="text-4xl font-bold bg-green-300 rounded-xl p-4 hover:bg-green-400 hover:scale-105 transition-all">
                            Add to cart
                        </button>
                    </form>
                </div>
            </div>
        </div>

        {{-- Секція відгуків --}}
        <div class="flex flex-col gap-4">
            <h2 class="text-2xl font-bold">Відгуки</h2>
            
            @include('components.review-form')

            <div class="reviewsList">
                @forelse($reviews as $review)
                    @include('components.review-card', ['review' => $review])
                @empty
                    <div class="text-center py-8 px-4 border-2 border-dashed border-gray-300 rounded-xl">
                        <p class="text-gray-500 text-lg">No reviews yet</p>
                        <p class="text-gray-400 text-sm mt-2">Be the first to review this product!</p>
                    </div>
                @endforelse
            </div>
        </div>
    </div>
@endsection