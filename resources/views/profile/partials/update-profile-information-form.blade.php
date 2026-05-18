<form method="POST" action="{{ route('profile.update') }}" class="space-y-4">
    @csrf
    @method('PATCH')

    <div class="flex items-center gap-4">
        <label for="name" class="w-48 font-medium text-gray-700">Name</label>
        <div class="flex-1">
            <input
                id="name"
                type="text"
                name="name"
                value="{{ old('name', $user->name) }}"
                class="w-full border-gray-300 rounded-md shadow-sm focus:border-blue-500 focus:ring-blue-500"
                required
            />
            @error('name')
                <div class="text-red-500 text-sm mt-1">{{ $message }}</div>
            @enderror
        </div>
    </div>

    <div class="flex items-center gap-4">
        <label for="email" class="w-48 font-medium text-gray-700">Email</label>
        <div class="flex-1">
            <input
                id="email"
                type="email"
                name="email"
                value="{{ old('email', $user->email) }}"
                class="w-full border-gray-300 rounded-md shadow-sm focus:border-blue-500 focus:ring-blue-500"
                required
            />
            @error('email')
                <div class="text-red-500 text-sm mt-1">{{ $message }}</div>
            @enderror
        </div>
    </div>

    <div class="flex items-center gap-4 mt-6">
        <button type="submit" class="px-6 py-2 bg-blue-600 text-white font-bold rounded-md hover:bg-blue-700 transition-colors">
            Save
        </button>

        @if (session('status') === 'profile-updated')
            <p class="text-green-600 font-medium">Saved.</p>
        @endif
    </div>
</form>