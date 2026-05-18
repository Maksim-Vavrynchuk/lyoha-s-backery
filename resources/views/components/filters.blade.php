<div class="flex flex-col gap-4 w-48">
    <div class="text-gray-800">Filters</div>
    
    <form action="{{ route('product.index') }}" method="GET" class="flex flex-col gap-4">
        
        {{-- Пошук --}}
        <input type="text" name="search" value="{{ request('search') }}" placeholder="Search" 
               class="border border-gray-300 p-2 rounded focus:outline-none focus:border-gray-400">

        {{-- Категорії (Виправлено порівняння) --}}
        <select name="category" class="border border-gray-300 p-2 rounded bg-white focus:outline-none focus:border-gray-400">
            <option value="">All Categories</option>
            @foreach($categories as $cat)
                {{-- Використовуємо query('category'), щоб брати саме ID з посилання, а не об'єкт --}}
                <option value="{{ $cat->id }}" {{ request()->query('category') == $cat->id ? 'selected' : '' }}>
                    {{ $cat->name }}
                </option>
            @endforeach
        </select>

        {{-- Ціни --}}
        <input type="number" name="min_price" value="{{ request('min_price') }}" placeholder="Min Price" min="0"
               class="border border-gray-300 p-2 rounded focus:outline-none focus:border-gray-400">
        
        <input type="number" name="max_price" value="{{ request('max_price') }}" placeholder="Max Price" min="0"
               class="border border-gray-300 p-2 rounded focus:outline-none focus:border-gray-400">

        <button type="submit" class="bg-green-200 hover:bg-green-300 text-black py-2 rounded text-center transition-colors">
            Search
        </button>
        
        <a href="{{ route('product.index') }}" class="bg-red-200 hover:bg-red-300 text-black py-2 rounded text-center block transition-colors">
            Reset
        </a>
        
    </form>
</div>