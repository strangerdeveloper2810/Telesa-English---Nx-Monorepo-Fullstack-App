<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Booking;
use App\Models\User;
use App\Models\Course;

class BookingSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Get users
        $student = User::where('email', 'student@telesa.com')->first();
        $teachers = User::where('role', 'teacher')->get();
        $courses = Course::all();

        if (!$student || $teachers->isEmpty() || $courses->isEmpty()) {
            return;
        }

        // Create sample bookings
        $bookings = [
            [
                'student_id' => $student->id,
                'teacher_id' => $teachers[0]->id,
                'course_id' => $courses[0]->id,
                'scheduled_at' => now()->addDays(1)->setTime(9, 0),
                'duration_minutes' => 60,
                'price' => 300000,
                'status' => 'pending',
                'notes' => 'First lesson with new student',
            ],
            [
                'student_id' => $student->id,
                'teacher_id' => $teachers[0]->id,
                'course_id' => $courses[1]->id,
                'scheduled_at' => now()->addDays(2)->setTime(14, 0),
                'duration_minutes' => 60,
                'price' => 350000,
                'status' => 'confirmed',
                'notes' => 'Business English lesson',
            ],
            [
                'student_id' => $student->id,
                'teacher_id' => $teachers[1]->id,
                'course_id' => $courses[2]->id,
                'scheduled_at' => now()->subDays(1)->setTime(10, 0),
                'duration_minutes' => 90,
                'price' => 450000,
                'status' => 'completed',
                'notes' => 'IELTS preparation completed',
            ],
            [
                'student_id' => $student->id,
                'teacher_id' => $teachers[2]->id,
                'course_id' => $courses[3]->id,
                'scheduled_at' => now()->addDays(3)->setTime(15, 0),
                'duration_minutes' => 45,
                'price' => 250000,
                'status' => 'pending',
                'notes' => 'Conversational practice',
            ],
            [
                'student_id' => $student->id,
                'teacher_id' => $teachers[0]->id,
                'course_id' => $courses[0]->id,
                'scheduled_at' => now()->subDays(3)->setTime(11, 0),
                'duration_minutes' => 60,
                'price' => 300000,
                'status' => 'completed',
                'notes' => 'Grammar lesson completed',
            ],
        ];

        foreach ($bookings as $bookingData) {
            Booking::create($bookingData);
        }

        // Create some notifications
        $notifications = [
            [
                'user_id' => $student->id,
                'type' => 'booking_reminder',
                'title' => 'Upcoming Lesson',
                'message' => 'You have a lesson with ' . $teachers[0]->name . ' tomorrow at 9:00 AM',
                'data' => ['booking_id' => 1],
                'is_read' => false,
            ],
            [
                'user_id' => $student->id,
                'type' => 'lesson_completed',
                'title' => 'Lesson Completed',
                'message' => 'Great job! You completed your IELTS lesson.',
                'data' => ['lesson_id' => 1],
                'is_read' => true,
                'read_at' => now()->subHours(2),
            ],
            [
                'user_id' => $teachers[0]->id,
                'type' => 'new_booking',
                'title' => 'New Booking',
                'message' => 'You have a new booking request from ' . $student->name,
                'data' => ['booking_id' => 1],
                'is_read' => false,
            ],
        ];

        foreach ($notifications as $notificationData) {
            \App\Models\Notification::create($notificationData);
        }
    }
}
