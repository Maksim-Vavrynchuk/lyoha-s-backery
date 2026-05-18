@extends('layouts.app')

@section('content')
<div class="max-w-7xl mx-auto px-4 py-12">
    {{-- Заголовок секції --}}
    <div class="text-center mb-12">
        <h2 class="text-3xl md:text-4xl font-extrabold text-gray-900 mb-3 tracking-tight">
            Оберіть категорію 🥐
        </h2>
        <p class="text-gray-500 max-w-xl mx-auto italic font-medium">
            Від свіжого хліба до найсолодших десертів — знайдіть те, що вам до душі в Lyoha's Bakery
        </p>
    </div>

    {{-- Сітка категорій --}}
    <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-8">
        @foreach($categories as $category)
            <a href="{{ route('category.show', [$category]) }}" 
               class="group flex flex-col items-center justify-center p-8 bg-white rounded-3xl border border-gray-100 shadow-sm hover:shadow-2xl hover:-translate-y-2 transition-all duration-300 ease-out active:scale-95">
                
                {{-- Кружечок з іконкою --}}
                <div class="w-20 h-20 bg-orange-50 rounded-full flex items-center justify-center text-4xl mb-5 group-hover:bg-orange-100 transition-colors duration-300">
                    @php
                        $name = strtolower($category->name);
                        $icon = '🍞'; // Іконка за замовчуванням
                        if(str_contains($name, 'croissant')) $icon = '🥐';
                        elseif(str_contains($name, 'bun') || str_contains($name, 'roll')) $icon = '🥯';
                        elseif(str_contains($name, 'donut')) $icon = '🍩';
                        elseif(str_contains($name, 'cake')) $icon = '🍰';
                        elseif(str_contains($name, 'cookie')) $icon = '🍪';
                        elseif(str_contains($name, 'muffin') || str_contains($name, 'cupcake')) $icon = '🧁';
                        elseif(str_contains($name, 'coffee') || str_contains($name, 'espresso')) $icon = '☕';
                        elseif(str_contains($name, 'tea')) $icon = '🍵';
                        elseif(str_contains($name, 'juice') || str_contains($name, 'smoothie')) $icon = '🥤';
                        elseif(str_contains($name, 'sandwich')) $icon = '🥪';
                        elseif(str_contains($name, 'tart') || str_contains($name, 'pie')) $icon = '🥧';
                        elseif(str_contains($name, 'bagel')) $icon = '🥯';
                    @endphp
                    <span class="transform group-hover:scale-125 transition-transform duration-300">{{ $icon }}</span>
                </div>

                {{-- Назва категорії --}}
                <h3 class="text-lg font-bold text-gray-800 group-hover:text-orange-600 transition-colors">
                    {{ $category->name }}
                </h3>

                {{-- Декоративна лінія знизу --}}
                <div class="mt-4 w-10 h-1 bg-orange-200 group-hover:w-20 group-hover:bg-orange-500 transition-all duration-500 rounded-full"></div>
                
                {{-- Підказка при наведенні --}}
                <span class="mt-3 text-xs text-gray-400 font-bold uppercase tracking-widest opacity-0 group-hover:opacity-100 transition-opacity duration-300">
                    Дивитись все
                </span>
            </a>
        @endforeach
    </div>
</div>
@endsection