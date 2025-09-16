<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Booking;
use App\Models\Teacher;
use App\Models\Course;

class BookingController extends Controller
{
    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'teacher_id' => 'required|exists:users,id',
            'course_id' => 'nullable|exists:courses,id',
            'scheduled_at' => 'required|date|after:now',
            'duration_minutes' => 'required|integer|min:30|max:120',
            'notes' => 'nullable|string'
        ]);

        // Get teacher info for pricing
        $teacher = Teacher::where('user_id', $request->teacher_id)->first();
        if (!$teacher) {
            return response()->json(['error' => 'Teacher not found'], 404);
        }

        $booking = Booking::create([
            'student_id' => $request->user()->id,
            'teacher_id' => $request->teacher_id,
            'course_id' => $request->course_id,
            'scheduled_at' => $request->scheduled_at,
            'duration_minutes' => $request->duration_minutes,
            'price' => $teacher->hourly_rate * ($request->duration_minutes / 60),
            'status' => 'pending',
            'notes' => $request->notes,
        ]);

        return response()->json($booking, 201);
    }

    /**
     * Get user's bookings
     */
    public function mine(Request $request)
    {
        $user = $request->user();

        if ($user->role === 'student') {
            $bookings = Booking::with(['teacher.user', 'course'])
                ->where('student_id', $user->id)
                ->orderBy('scheduled_at', 'desc')
                ->get();
        } elseif ($user->role === 'teacher') {
            $bookings = Booking::with(['student', 'course'])
                ->where('teacher_id', $user->id)
                ->orderBy('scheduled_at', 'desc')
                ->get();
        } else {
            $bookings = Booking::with(['student', 'teacher.user', 'course'])
                ->orderBy('scheduled_at', 'desc')
                ->get();
        }

        return response()->json($bookings);
    }

    /**
     * Cancel a booking
     */
    public function cancel(Request $request, string $id)
    {
        $booking = Booking::findOrFail($id);

        // Check if user can cancel this booking
        if ($booking->student_id !== $request->user()->id &&
            $booking->teacher_id !== $request->user()->id &&
            $request->user()->role !== 'admin') {
            return response()->json(['error' => 'Unauthorized'], 403);
        }

        $booking->update(['status' => 'cancelled']);

        return response()->json($booking);
    }

    /**
     * Confirm a booking
     */
    public function confirm(Request $request, string $id)
    {
        $booking = Booking::findOrFail($id);

        // Check if user can confirm this booking
        if ($booking->teacher_id !== $request->user()->id && $request->user()->role !== 'admin') {
            return response()->json(['error' => 'Unauthorized'], 403);
        }

        $booking->update(['status' => 'confirmed']);

        return response()->json($booking);
    }

    /**
     * Complete a booking
     */
    public function complete(Request $request, string $id)
    {
        $booking = Booking::findOrFail($id);

        // Check if user can complete this booking
        if ($booking->teacher_id !== $request->user()->id && $request->user()->role !== 'admin') {
            return response()->json(['error' => 'Unauthorized'], 403);
        }

        $booking->update(['status' => 'completed']);

        return response()->json($booking);
    }

    /**
     * Get available time slots for a teacher on a specific date
     */
    public function availableSlots(Request $request, string $teacherId)
    {
        $request->validate([
            'date' => 'required|date|after_or_equal:today'
        ]);

        $date = $request->date;
        $startOfDay = $date . ' 00:00:00';
        $endOfDay = $date . ' 23:59:59';

        // Get existing bookings for this teacher on this date
        $existingBookings = Booking::where('teacher_id', $teacherId)
            ->whereBetween('scheduled_at', [$startOfDay, $endOfDay])
            ->whereIn('status', ['pending', 'confirmed'])
            ->get();

        // Define available time slots (8 AM to 6 PM)
        $availableSlots = [];
        $startHour = 8;
        $endHour = 18;

        for ($hour = $startHour; $hour < $endHour; $hour++) {
            for ($minute = 0; $minute < 60; $minute += 30) {
                $slotTime = sprintf('%02d:%02d:00', $hour, $minute);
                $slotDateTime = $date . ' ' . $slotTime;

                // Check if this slot is already booked
                $isBooked = $existingBookings->contains(function ($booking) use ($slotDateTime) {
                    $bookingStart = date('H:i:s', strtotime($booking->scheduled_at));
                    $bookingEnd = date('H:i:s', strtotime($booking->scheduled_at . ' +' . $booking->duration_minutes . ' minutes'));
                    $slotTime = date('H:i:s', strtotime($slotDateTime));

                    return $slotTime >= $bookingStart && $slotTime < $bookingEnd;
                });

                $availableSlots[] = [
                    'time' => $slotTime,
                    'available' => !$isBooked,
                    'formatted_time' => date('g:i A', strtotime($slotDateTime))
                ];
            }
        }

        return response()->json([
            'date' => $date,
            'teacher_id' => $teacherId,
            'slots' => $availableSlots
        ]);
    }

    /**
     * Create a booking with payment processing
     */
    public function createBooking(Request $request)
    {
        $request->validate([
            'teacher_id' => 'required|exists:users,id',
            'scheduled_at' => 'required|date|after:now',
            'duration_minutes' => 'required|integer|min:30|max:120',
            'payment_method' => 'required|string|in:credit_card,bank_transfer,wallet',
            'notes' => 'nullable|string'
        ]);

        // Get teacher info for pricing
        $teacher = Teacher::where('user_id', $request->teacher_id)->first();
        if (!$teacher) {
            return response()->json(['error' => 'Teacher not found'], 404);
        }

        // Check if the time slot is still available
        $existingBooking = Booking::where('teacher_id', $request->teacher_id)
            ->where('scheduled_at', $request->scheduled_at)
            ->whereIn('status', ['pending', 'confirmed'])
            ->first();

        if ($existingBooking) {
            return response()->json(['error' => 'Time slot is no longer available'], 409);
        }

        $price = $teacher->hourly_rate * ($request->duration_minutes / 60);

        $booking = Booking::create([
            'student_id' => $request->user()->id,
            'teacher_id' => $request->teacher_id,
            'scheduled_at' => $request->scheduled_at,
            'duration_minutes' => $request->duration_minutes,
            'price' => $price,
            'status' => 'pending',
            'notes' => $request->notes,
            'payment_method' => $request->payment_method,
            'payment_status' => 'pending',
        ]);

        // Simulate payment processing (always successful for demo)
        $booking->update([
            'payment_status' => 'completed',
            'status' => 'confirmed'
        ]);

        return response()->json([
            'booking' => $booking->load(['teacher', 'student']),
            'message' => 'Booking created and payment processed successfully'
        ], 201);
    }

    /**
     * Get teacher's bookings
     */
    public function teacherBookings(Request $request)
    {
        $user = $request->user();

        // Check if user is a teacher
        $teacher = Teacher::where('user_id', $user->id)->first();
        if (!$teacher) {
            return response()->json(['error' => 'User is not a teacher'], 403);
        }

        $bookings = Booking::where('teacher_id', $user->id)
            ->with(['student', 'course'])
            ->orderBy('scheduled_at', 'desc')
            ->get();

        return response()->json($bookings);
    }
}
