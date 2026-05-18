@extends('layouts.app')

@section('content')
    <div class="max-w-6xl mx-auto">
        <h1 class="text-3xl font-bold mb-6">Shopping Cart</h1>
        
        @if($cart && $cart->items->count() > 0)
            <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
                <div class="lg:col-span-2">
                    <div class="bg-white rounded-lg shadow-md p-6">
                        @foreach($cart->items as $item)
                            <div class="flex items-center justify-between border-b pb-4 mb-4 last:border-b-0 last:pb-0 last:mb-0">
                                <div class="flex items-center space-x-4">
                                    <img src="{{ asset($item->product->getImage()) }}" alt="{{ $item->product->name }}" class="w-20 h-20 object-cover rounded">
                                    <div>
                                        <h3 class="font-semibold">{{ $item->product->name }}</h3>
                                        <p class="text-gray-600">{{ number_format($item->price, 2) }} грн</p>
                                    </div>
                                </div>
                                
                                <div class="flex items-center space-x-4">
                                    <div class="flex items-center space-x-2">
                                        {{-- КНОПКА МІНУС --}}
                                        <form action="{{ route('cart.update', $item->id) }}" method="POST" class="inline">
                                            @csrf
                                            @method('PUT')
                                            <input type="hidden" name="quantity" value="{{ $item->quantity - 1 }}">
                                            <button type="submit" 
                                                    class="w-8 h-8 rounded-full bg-gray-200 hover:bg-gray-300 flex items-center justify-center"
                                                    {{ $item->quantity <= 1 ? 'disabled' : '' }}>
                                                -
                                            </button>
                                        </form>

                                        <span class="w-12 text-center font-bold">{{ $item->quantity }}</span>

                                        {{-- КНОПКА ПЛЮС --}}
                                        <form action="{{ route('cart.update', $item->id) }}" method="POST" class="inline">
                                            @csrf
                                            @method('PUT')
                                            <input type="hidden" name="quantity" value="{{ $item->quantity + 1 }}">
                                            <button type="submit" 
                                                    class="w-8 h-8 rounded-full bg-gray-200 hover:bg-gray-300 flex items-center justify-center">
                                                +
                                            </button>
                                        </form>
                                    </div>
                                    
                                    <div class="text-right min-w-[100px]">
                                        <p class="font-semibold text-lg">{{ number_format($item->quantity * $item->price, 2) }} грн</p>
                                        
                                        {{-- КНОПКА ВИДАЛЕННЯ --}}
                                        <form action="{{ route('cart.remove', $item->id) }}" method="POST" class="inline">
                                            @csrf
                                            @method('DELETE')
                                            <button type="submit" 
                                                    onclick="return confirm('Remove this item?')"
                                                    class="text-red-500 hover:text-red-700 text-sm font-bold transition-colors">
                                                Remove
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        @endforeach
                    </div>
                </div>
                
                <div class="lg:col-span-1">
                    <div class="bg-white rounded-lg shadow-md p-6">
                        <h2 class="text-xl font-semibold mb-4">Order Summary</h2>
                        
                        <div class="space-y-2 mb-4 text-gray-700">
                            <div class="flex justify-between">
                                <span>Subtotal:</span>
                                <span>{{ number_format($total, 2) }} грн</span>
                            </div>
                            <div class="flex justify-between text-green-600">
                                <span>Shipping:</span>
                                <span>Free</span>
                            </div>
                            <div class="flex justify-between font-bold text-xl pt-2 border-t text-gray-900">
                                <span>Total:</span>
                                <span>{{ number_format($total, 2) }} грн</span>
                            </div>
                        </div>
                        
                        <form action="{{ route('checkout') }}" method="POST">
                            @csrf
                            <button type="submit" class="w-full bg-lime-500 text-white py-4 rounded-xl font-bold hover:bg-lime-600 transition shadow-lg shadow-lime-100">
                                Proceed to Checkout
                            </button>
                        </form>
                        
                        <a href="{{ route('product.index') }}" class="block w-full text-center py-3 mt-4 text-gray-500 hover:text-gray-800 font-medium transition">
                            ← Continue Shopping
                        </a>
                    </div>
                </div>
            </div>
        @else
            <div class="bg-white rounded-lg shadow-md p-12 text-center">
                <div class="mb-6">
                    <svg class="w-24 h-24 mx-auto text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z"></path>
                    </svg>
                </div>
                <h2 class="text-2xl font-semibold mb-2">Your cart is empty</h2>
                <p class="text-gray-600 mb-6">Looks like you haven't added any products to your cart yet.</p>
                <a href="{{ route('product.index') }}" class="inline-block bg-lime-500 text-white px-8 py-3 rounded-lg font-bold hover:bg-lime-600 transition">
                    Start Shopping
                </a>
            </div>
        @endif
    </div>
@endsection