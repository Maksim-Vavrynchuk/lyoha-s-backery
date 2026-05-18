<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Storage;

class Product extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'description',
        'price',
        'weight',
        'height',
        'category_id',
        'image_path',
        'stock',
        'is_active',
    ];

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    public function orderItems()
    {
        return $this->hasMany(OrderItem::class);
    }

    public function getImage()
    {
        // 1. Перевіряємо, чи є картинка в базі і чи існує вона фізично
        if ($this->image_path && Storage::disk('public')->exists($this->image_path)) {
            return Storage::url($this->image_path);
        }

        // 2. Магія: генеруємо стильну заглушку з назвою товару!
        // Розмір 600x400, колір фону персиковий (ffccaa), текст темний
        return 'https://placehold.co/600x400/ffccaa/333333?font=Montserrat&text=' . urlencode($this->name);
    }

    public function reviews()
    {
        return $this->hasMany(Review::class);
    }
}
