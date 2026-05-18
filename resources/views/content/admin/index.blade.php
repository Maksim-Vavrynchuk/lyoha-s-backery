@extends('layouts.app')

@section('content')
<div class="w-full max-w-2xl mx-auto px-4 py-6">
    <h1 class="text-2xl sm:text-3xl font-bold text-gray-800 mb-6 text-center">Admin Panel</h1>

    <div class="mb-6 bg-white p-4 sm:p-5 border border-gray-100 rounded-xl shadow-sm w-full">
        <h2 class="font-bold text-lg sm:text-xl text-gray-900">Orders</h2>
        <p class="text-gray-500 text-sm mt-1">Manage customer orders</p>
    </div>

    <div class="bg-white p-5 sm:p-6 border border-gray-100 rounded-xl shadow-md w-full">
        <form action="{{ route('product.store') }}" method="POST" enctype="multipart/form-data" class="space-y-4">
            @csrf

            <div>
                <label for="name" class="block text-sm font-medium text-gray-700 mb-1">Назва</label>
                <input type="text" name="name" id="name" value="{{ old('name') }}"
                       class="w-full rounded-lg shadow-sm p-2 border @error('name') border-red-500 focus:ring-red-500 focus:border-red-500 @else border-gray-300 focus:ring-rose-500 focus:border-rose-500 @enderror">
                @error('name')
                    <span class="text-red-500 text-xs mt-1 block font-medium">Поле назви є обов'язковим для заповнення.</span>
                @enderror
            </div>

            <div>
                <label for="description" class="block text-sm font-medium text-gray-700 mb-1">Опис</label>
                <textarea name="description" id="description" rows="3"
                          class="w-full rounded-lg shadow-sm p-2 border @error('description') border-red-500 focus:ring-red-500 focus:border-red-500 @else border-gray-300 focus:ring-rose-500 focus:border-rose-500 @enderror">{{ old('description') }}</textarea>
                @error('description')
                    <span class="text-red-500 text-xs mt-1 block font-medium">Поле опису є обов'язковим для заповнення.</span>
                @enderror
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                <div>
                    <label for="price" class="block text-sm font-medium text-gray-700 mb-1">Ціна</label>
                    <input type="text" name="price" id="price" value="{{ old('price') }}"
                           class="w-full rounded-lg shadow-sm p-2 border @error('price') border-red-500 focus:ring-red-500 focus:border-red-500 @else border-gray-300 focus:ring-rose-500 focus:border-rose-500 @enderror">
                    @error('price')
                        <span class="text-red-500 text-xs mt-1 block font-medium">Поле ціни є обов'язковим для заповнення.</span>
                    @enderror
                </div>
                <div>
                    <label for="stock" class="block text-sm font-medium text-gray-700 mb-1">Кількість</label>
                    <input type="number" name="stock" id="stock" value="{{ old('stock') }}"
                           class="w-full rounded-lg shadow-sm p-2 border @error('stock') border-red-500 focus:ring-red-500 focus:border-red-500 @else border-gray-300 focus:ring-rose-500 focus:border-rose-500 @enderror">
                    @error('stock')
                        <span class="text-red-500 text-xs mt-1 block font-medium">Вкажіть кількість товару на складі.</span>
                    @enderror
                </div>
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                <div>
                    <label for="weight" class="block text-sm font-medium text-gray-700 mb-1">Вага (кг)</label>
                    <input type="text" name="weight" id="weight" value="{{ old('weight') }}"
                           class="w-full rounded-lg shadow-sm p-2 border @error('weight') border-red-500 focus:ring-red-500 focus:border-red-500 @else border-gray-300 focus:ring-rose-500 focus:border-rose-500 @enderror">
                    @error('weight')
                        <span class="text-red-500 text-xs mt-1 block font-medium">Поле ваги є обов'язковим для заповнення.</span>
                    @enderror
                </div>
                <div>
                    <label for="height" class="block text-sm font-medium text-gray-700 mb-1">Висота (см)</label>
                    <input type="text" name="height" id="height" value="{{ old('height') }}"
                           class="w-full rounded-lg shadow-sm p-2 border @error('height') border-red-500 focus:ring-red-500 focus:border-red-500 @else border-gray-300 focus:ring-rose-500 focus:border-rose-500 @enderror">
                    @error('height')
                        <span class="text-red-500 text-xs mt-1 block font-medium">Поле висоти є обов'язковим для заповнення.</span>
                    @enderror
                </div>
            </div>

            <div>
                <label for="category_id" class="block text-sm font-medium text-gray-700 mb-1">Категорія</label>
                <select name="category_id" id="category_id"
                        class="w-full rounded-lg shadow-sm p-2 border @error('category_id') border-red-500 focus:ring-red-500 focus:border-red-500 @else border-gray-300 focus:ring-rose-500 focus:border-rose-500 @enderror">
                    <option value="">Оберіть категорію</option>
                    @foreach($categories as $category)
                        <option value="{{ $category->id }}" {{ old('category_id') == $category->id ? 'selected' : '' }}>
                            {{ $category->name }}
                        </option>
                    @endforeach
                </select>
                @error('category_id')
                    <span class="text-red-500 text-xs mt-1 block font-medium">Будь ласка, оберіть категорію випічки.</span>
                @enderror
            </div>

            <div>
                <label for="image_path" class="block text-sm font-medium text-gray-700 mb-1">Фото</label>
                <input type="file" name="image_path" id="image_path"
                       class="w-full text-sm text-gray-500 border p-1 rounded-lg @error('image_path') border-red-500 @else border-gray-300 @enderror">
                @error('image_path')
                    <span class="text-red-500 text-xs mt-1 block font-medium">Завантажте зображення для товару.</span>
                @enderror
            </div>

            <div class="flex items-center pt-2">
                <input type="checkbox" name="is_active" id="is_active" value="1" {{ old('is_active', true) ? 'checked' : '' }}
                       class="h-4 w-4 text-rose-600 border-gray-300 rounded focus:ring-rose-500">
                <label for="is_active" class="ml-2 block text-sm text-gray-900 font-medium">Активний товар</label>
            </div>

            <div class="pt-2">
                <button type="submit" class="w-full bg-rose-600 hover:bg-rose-700 text-white font-bold py-2 px-4 rounded-lg shadow transition duration-150">
                    Створити товар
                </button>
            </div>
        </form>
    </div>
</div>
@endsection