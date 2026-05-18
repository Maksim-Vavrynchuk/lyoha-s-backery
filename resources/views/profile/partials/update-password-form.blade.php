<form method="POST" action="{{ route('password.update') }}" class="space-y-4">
    @csrf
    @method('PUT')

    <div class="flex items-center gap-4">
        <label for="current_password" class="w-48 font-medium text-gray-700">Current Password</label>
        <div class="flex-1">
            <input id="current_password" type="password" name="current_password" class="w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500" required />
            @error('current_password') <div class="text-red-500 text-sm mt-1">{{ $message }}</div> @enderror
        </div>
    </div>

    <div class="flex items-center gap-4">
        <label for="password" class="w-48 font-medium text-gray-700">New Password</label>
        <div class="flex-1">
            <input id="password" type="password" name="password" class="w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500" required />
            @error('password') <div class="text-red-500 text-sm mt-1">{{ $message }}</div> @enderror
        </div>
    </div>

    <div class="flex items-center gap-4">
        <label for="password_confirmation" class="w-48 font-medium text-gray-700">Confirm Password</label>
        <div class="flex-1">
            <input id="password_confirmation" type="password" name="password_confirmation" class="w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500" required />
        </div>
    </div>

    <div class="flex items-center gap-4 mt-6">
        <button type="submit" class="px-6 py-2 bg-blue-600 text-white font-bold rounded-md hover:bg-blue-700 transition shadow-sm">
            Update Password
        </button>
        @if (session('status') === 'password-updated')
            <p class="text-green-600 font-medium italic">Saved.</p>
        @endif
    </div>
</form>