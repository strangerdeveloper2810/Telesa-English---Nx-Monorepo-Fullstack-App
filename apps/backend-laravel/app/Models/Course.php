<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Course extends Model
{
    protected $fillable = [
        'title',
        'description',
        'level',
        'category',
        'total_lessons',
        'price',
        'duration_per_lesson',
        'image_url',
        'is_active',
    ];

    protected $casts = [
        'price' => 'decimal:2',
        'is_active' => 'boolean',
    ];

    public function lessons()
    {
        return $this->hasMany(Lesson::class);
    }

    public function bookings()
    {
        return $this->hasMany(Booking::class);
    }

    public function progress()
    {
        return $this->hasMany(Progress::class);
    }
}
