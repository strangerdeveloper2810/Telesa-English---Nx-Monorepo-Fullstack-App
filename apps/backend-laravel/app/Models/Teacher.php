<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Teacher extends Model
{
    protected $fillable = [
        'user_id',
        'specialization',
        'bio',
        'hourly_rate',
        'available_timeslots',
        'rating',
        'total_reviews',
        'is_active',
    ];

    protected $casts = [
        'available_timeslots' => 'array',
        'hourly_rate' => 'decimal:2',
        'rating' => 'decimal:2',
        'is_active' => 'boolean',
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function bookings()
    {
        return $this->hasManyThrough(Booking::class, User::class, 'id', 'teacher_id', 'user_id', 'id');
    }
}
