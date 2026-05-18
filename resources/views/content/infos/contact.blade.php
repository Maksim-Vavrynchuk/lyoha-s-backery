@extends('layouts.app')

@section('content')
<div class="max-w-7xl mx-auto p-6 mt-8">
    <h1 class="text-4xl font-extrabold text-center text-gray-900 mb-12">Зв'яжіться з нами</h1>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-12 bg-white p-8 rounded-2xl shadow-sm border border-gray-100">
        {{-- Ліва частина: Інформація --}}
        <div class="flex flex-col gap-6">
            <h2 class="text-2xl font-bold text-gray-800 border-b pb-4">Наші контакти</h2>
            
            <div class="flex items-center gap-4 text-lg text-gray-600">
                <span class="text-2xl">📍</span>
                <p>вул. Пекарська, 1, Київ, Україна</p>
            </div>
            <div class="flex items-center gap-4 text-lg text-gray-600">
                <span class="text-2xl">📞</span>
                <p>+38 (099) 123-45-67</p>
            </div>
            <div class="flex items-center gap-4 text-lg text-gray-600">
                <span class="text-2xl">✉️</span>
                <p>hello@lyohasbakery.com</p>
            </div>
            
            <div class="mt-4 p-4 bg-red-50 rounded-xl border border-red-100">
                <p class="font-bold text-red-600 mb-2">🕒 Графік роботи:</p>
                <p class="text-gray-600">Пн - Пт: 08:00 - 20:00<br>Сб - Нд: 09:00 - 18:00</p>
            </div>
        </div>

        {{-- Права частина: Форма --}}
        <div class="bg-gray-50 p-6 rounded-xl border border-gray-100">
            <h2 class="text-2xl font-bold text-gray-800 mb-6">Напишіть нам</h2>
            <form action="" method="POST" class="space-y-4">
                @csrf
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Ваше ім'я</label>
                    <input type="text" class="w-full border-gray-300 rounded-md shadow-sm focus:ring-red-500 focus:border-red-500">
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Email</label>
                    <input type="email" class="w-full border-gray-300 rounded-md shadow-sm focus:ring-red-500 focus:border-red-500">
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Повідомлення</label>
                    <textarea rows="4" class="w-full border-gray-300 rounded-md shadow-sm focus:ring-red-500 focus:border-red-500"></textarea>
                </div>
                <button type="button" class="w-full bg-red-500 text-white font-bold py-3 rounded-lg hover:bg-red-600 transition shadow-md">
                    Відправити
                </button>
            </form>
        </div>
    </div>
</div>
@endsection