<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">

    <title>{{ config('app.name', 'Laravel Bakery') }}</title>

    <link rel="preconnect" href="https://fonts.bunny.net">
    <link href="https://fonts.bunny.net/css?family=figtree:400,500,600&display=swap" rel="stylesheet"/>

    @vite(['resources/css/app.css', 'resources/js/app.js'])
</head>
<body class="bg-gray-50 antialiased">

    {{-- КРАСИВЕ СПОВІЩЕННЯ --}}
    @if(session('success'))
        <div id="toast" class="fixed top-20 right-5 z-[100] animate-fade-in-down">
            <div class="bg-white border-l-4 border-green-500 shadow-2xl rounded-xl p-4 flex items-center gap-4 min-w-[320px]">
                <div class="bg-green-100 p-2 rounded-full text-2xl">
                    ✅
                </div>
                <div class="flex-1">
                    <p class="font-bold text-gray-900">Успішно!</p>
                    <p class="text-gray-600 text-sm">{{ session('success') }}</p>
                </div>
                <button onclick="this.parentElement.parentElement.remove()" class="text-gray-400 hover:text-gray-600">
                    ✕
                </button>
            </div>
        </div>

        <script>
            // Автоматичне зникнення через 3 секунди
            setTimeout(() => {
                const toast = document.getElementById('toast');
                if (toast) {
                    toast.style.opacity = '0';
                    toast.style.transition = 'opacity 0.5s ease';
                    setTimeout(() => toast.remove(), 500);
                }
            }, 3000);
        </script>
    @endif

    @include('layouts.partials.header')

    <main class="max-w-5xl mx-auto p-4 w-full min-h-screen">
    @yield('content')
    </main>

    @include('layouts.partials.footer')

    <style>
        @keyframes fade-in-down {
            0% { opacity: 0; transform: translateY(-20px); }
            100% { opacity: 1; transform: translateY(0); }
        }
        .animate-fade-in-down {
            animation: fade-in-down 0.5s ease-out;
        }
    </style>
</body>
</html>