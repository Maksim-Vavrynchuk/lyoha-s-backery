<form method="POST" action="{{ route('profile.destroy') }}" class="space-y-4">
    @csrf
    @method('DELETE')

    <p class="text-sm text-red-600 font-semibold border border-red-500 bg-red-50 p-3 rounded-md mb-4">
        This action is permanent and cannot be undone.
    </p>

    <div class="flex items-center gap-4">
        <label for="password_delete" class="w-48 font-medium text-gray-700">Your Password</label>
        <div class="flex-1">
            <input 
                id="password_delete" 
                type="password" 
                name="password" 
                class="w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500" 
                placeholder="Enter password to confirm" 
                required 
            />
            @error('password') 
                <div class="text-red-500 text-sm mt-1">{{ $message }}</div> 
            @enderror
        </div>
    </div>

    <div class="mt-6">
        <button type="submit" 
                class="px-6 py-2 bg-blue-600 text-white font-bold rounded-md hover:bg-blue-700 transition shadow-sm">
            Delete Account
        </button>
    </div>
</form>