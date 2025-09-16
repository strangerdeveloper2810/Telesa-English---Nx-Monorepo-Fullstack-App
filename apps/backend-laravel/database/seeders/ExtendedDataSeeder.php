<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\Teacher;
use App\Models\Course;
use App\Models\Booking;
use App\Models\Notification;
use App\Models\Progress;
use Carbon\Carbon;

class ExtendedDataSeeder extends Seeder
{
    public function run(): void
    {
        // Create additional students
        $students = [
            ['name' => 'Nguyen Van An', 'email' => 'an.nguyen@telesa.com', 'password' => bcrypt('password'), 'role' => 'student', 'phone' => '+84 901 234 567', 'date_of_birth' => '1998-03-20'],
            ['name' => 'Tran Thi Binh', 'email' => 'binh.tran@telesa.com', 'password' => bcrypt('password'), 'role' => 'student', 'phone' => '+84 902 345 678', 'date_of_birth' => '1996-07-15'],
            ['name' => 'Le Van Cuong', 'email' => 'cuong.le@telesa.com', 'password' => bcrypt('password'), 'role' => 'student', 'phone' => '+84 903 456 789', 'date_of_birth' => '1999-11-08'],
            ['name' => 'Pham Thi Dung', 'email' => 'dung.pham@telesa.com', 'password' => bcrypt('password'), 'role' => 'student', 'phone' => '+84 904 567 890', 'date_of_birth' => '1997-05-25'],
            ['name' => 'Hoang Van Em', 'email' => 'em.hoang@telesa.com', 'password' => bcrypt('password'), 'role' => 'student', 'phone' => '+84 905 678 901', 'date_of_birth' => '1995-09-12'],
        ];

        foreach ($students as $studentData) {
            User::updateOrCreate(['email' => $studentData['email']], $studentData);
        }

        // Create additional teachers
        $teachers = [
            ['name' => 'David Wilson', 'email' => 'david.wilson@telesa.com', 'password' => bcrypt('password'), 'role' => 'teacher', 'phone' => '+84 906 789 012', 'date_of_birth' => '1987-04-18', 'specialization' => ['IELTS', 'TOEFL'], 'bio' => 'Native English speaker with 6 years of teaching experience.', 'hourly_rate' => 450000, 'rating' => 4.8, 'total_reviews' => 78],
            ['name' => 'Lisa Anderson', 'email' => 'lisa.anderson@telesa.com', 'password' => bcrypt('password'), 'role' => 'teacher', 'phone' => '+84 907 890 123', 'date_of_birth' => '1990-12-03', 'specialization' => ['Conversational English', 'Pronunciation'], 'bio' => 'Experienced teacher focused on improving speaking skills.', 'hourly_rate' => 380000, 'rating' => 4.6, 'total_reviews' => 65],
            ['name' => 'James Brown', 'email' => 'james.brown@telesa.com', 'password' => bcrypt('password'), 'role' => 'teacher', 'phone' => '+84 908 901 234', 'date_of_birth' => '1985-08-27', 'specialization' => ['Business English', 'Professional Communication'], 'bio' => 'Business English expert with corporate training background.', 'hourly_rate' => 520000, 'rating' => 4.9, 'total_reviews' => 92],
            ['name' => 'Maria Garcia', 'email' => 'maria.garcia@telesa.com', 'password' => bcrypt('password'), 'role' => 'teacher', 'phone' => '+84 909 012 345', 'date_of_birth' => '1988-06-14', 'specialization' => ['General English', 'Grammar'], 'bio' => 'Grammar specialist helping students master English fundamentals.', 'hourly_rate' => 350000, 'rating' => 4.4, 'total_reviews' => 56],
        ];

        foreach ($teachers as $teacherData) {
            $userData = [
                'name' => $teacherData['name'],
                'email' => $teacherData['email'],
                'password' => $teacherData['password'],
                'role' => $teacherData['role'],
                'phone' => $teacherData['phone'],
                'date_of_birth' => $teacherData['date_of_birth'],
            ];

            $user = User::updateOrCreate(['email' => $teacherData['email']], $userData);

            Teacher::updateOrCreate(['user_id' => $user->id], [
                'user_id' => $user->id,
                'specialization' => json_encode($teacherData['specialization']),
                'bio' => $teacherData['bio'],
                'hourly_rate' => $teacherData['hourly_rate'],
                'rating' => $teacherData['rating'],
                'total_reviews' => $teacherData['total_reviews'],
                'available_timeslots' => json_encode([
                    'monday' => ['09:00', '10:00', '14:00', '15:00', '16:00'],
                    'tuesday' => ['09:00', '10:00', '14:00', '15:00', '16:00'],
                    'wednesday' => ['09:00', '10:00', '14:00', '15:00', '16:00'],
                    'thursday' => ['09:00', '10:00', '14:00', '15:00', '16:00'],
                    'friday' => ['09:00', '10:00', '14:00', '15:00', '16:00'],
                    'saturday' => ['09:00', '10:00', '14:00'],
                    'sunday' => ['10:00', '14:00', '15:00'],
                ]),
            ]);
        }

        // Create additional courses
        $courses = [
            ['title' => 'IELTS Preparation - Advanced', 'description' => 'Comprehensive IELTS preparation for advanced learners targeting band 7+', 'level' => 'Advanced', 'category' => 'IELTS', 'total_lessons' => 20, 'price' => 500000, 'duration_per_lesson' => 90, 'image_url' => 'https://via.placeholder.com/300x200?text=IELTS+Advanced'],
            ['title' => 'TOEFL iBT Complete Course', 'description' => 'Complete TOEFL iBT preparation covering all four skills', 'level' => 'Intermediate', 'category' => 'TOEFL', 'total_lessons' => 25, 'price' => 600000, 'duration_per_lesson' => 120, 'image_url' => 'https://via.placeholder.com/300x200?text=TOEFL+Complete'],
            ['title' => 'English for Kids (6-12 years)', 'description' => 'Fun and interactive English learning for children', 'level' => 'Beginner', 'category' => 'Kids English', 'total_lessons' => 15, 'price' => 250000, 'duration_per_lesson' => 45, 'image_url' => 'https://via.placeholder.com/300x200?text=Kids+English'],
            ['title' => 'Academic Writing', 'description' => 'Master academic writing skills for university and research', 'level' => 'Advanced', 'category' => 'Academic English', 'total_lessons' => 18, 'price' => 450000, 'duration_per_lesson' => 90, 'image_url' => 'https://via.placeholder.com/300x200?text=Academic+Writing'],
        ];

        foreach ($courses as $courseData) {
            Course::updateOrCreate(['title' => $courseData['title']], $courseData);
        }

        // Create extensive booking data for charts
        $this->createBookingData();
        $this->createNotifications();
        $this->createProgressData();

        $this->command->info('Extended data created successfully!');
    }

    private function createBookingData() {
        $students = User::where('role', 'student')->get();
        $teachers = User::where('role', 'teacher')->get();
        $courses = Course::all();

        $bookingData = [];
        $baseDate = Carbon::now()->subMonths(6);

        // Create bookings for the last 6 months
        for ($month = 0; $month < 6; $month++) {
            $monthDate = $baseDate->copy()->addMonths($month);
            $bookingsPerMonth = rand(15, 25);

            for ($i = 0; $i < $bookingsPerMonth; $i++) {
                $day = rand(1, 28);
                $hour = rand(9, 17);
                $minute = rand(0, 1) * 30;

                $scheduledAt = $monthDate->copy()->setDay($day)->setTime($hour, $minute);

                if ($scheduledAt->isFuture()) continue;

                $student = $students->random();
                $teacher = $teachers->random();
                $course = $courses->random();

                $statuses = ['completed', 'confirmed', 'pending', 'cancelled'];
                $weights = [60, 25, 10, 5];
                $status = $this->weightedRandom($statuses, $weights);

                $bookingData[] = [
                    'student_id' => $student->id,
                    'teacher_id' => $teacher->id,
                    'course_id' => $course->id,
                    'scheduled_at' => $scheduledAt,
                    'duration_minutes' => rand(45, 120),
                    'price' => $course->price + rand(-50000, 100000),
                    'status' => $status,
                    'notes' => $this->getRandomNotes($status),
                    'created_at' => $scheduledAt->copy()->subDays(rand(1, 30)),
                    'updated_at' => $scheduledAt->copy()->subDays(rand(0, 10)),
                ];
            }
        }

        foreach ($bookingData as $booking) {
            Booking::create($booking);
        }
    }

    private function createNotifications() {
        $students = User::where('role', 'student')->get();

        foreach ($students as $student) {
            $notificationCount = rand(2, 5);

            for ($i = 0; $i < $notificationCount; $i++) {
                $types = ['booking_reminder', 'lesson_completed', 'new_course', 'achievement'];
                $type = $types[array_rand($types)];

                Notification::create([
                    'user_id' => $student->id,
                    'type' => $type,
                    'title' => $this->getNotificationTitle($type),
                    'message' => $this->getNotificationMessage($type),
                    'data' => json_encode(['test' => true]),
                    'is_read' => rand(0, 1),
                    'read_at' => rand(0, 1) ? now()->subDays(rand(1, 30)) : null,
                    'created_at' => now()->subDays(rand(1, 60)),
                ]);
            }
        }
    }

    private function createProgressData() {
        $students = User::where('role', 'student')->get();
        $courses = Course::all();

        foreach ($students as $student) {
            foreach ($courses as $course) {
                if (rand(0, 1)) {
                    $completedLessons = rand(1, $course->total_lessons);

                    // Create progress for each completed lesson
                    for ($i = 1; $i <= $completedLessons; $i++) {
                        Progress::create([
                            'user_id' => $student->id,
                            'course_id' => $course->id,
                            'lesson_id' => $i, // Assuming lesson IDs start from 1
                            'is_completed' => true,
                            'score' => rand(70, 100),
                            'notes' => 'Lesson completed successfully',
                            'completed_at' => now()->subDays(rand(1, 30)),
                        ]);
                    }
                }
            }
        }
    }

    private function weightedRandom($items, $weights) {
        $totalWeight = array_sum($weights);
        $random = mt_rand(1, $totalWeight);

        foreach ($items as $index => $item) {
            $random -= $weights[$index];
            if ($random <= 0) return $item;
        }

        return end($items);
    }

    private function getRandomNotes($status) {
        $notes = [
            'completed' => ['Great lesson! Student showed excellent progress.', 'Lesson completed successfully. Homework assigned.', 'Student mastered the new grammar concepts.'],
            'confirmed' => ['Lesson confirmed. Looking forward to teaching.', 'Confirmed booking. Materials prepared.', 'Ready for the upcoming lesson.'],
            'pending' => ['Waiting for student confirmation.', 'New booking request received.', 'Pending student response.'],
            'cancelled' => ['Cancelled due to student request.', 'Rescheduled for next week.', 'Student had emergency.'],
        ];

        return $notes[$status][array_rand($notes[$status])];
    }

    private function getNotificationTitle($type) {
        $titles = [
            'booking_reminder' => 'Upcoming Lesson',
            'lesson_completed' => 'Lesson Completed',
            'new_course' => 'New Course Available',
            'achievement' => 'Achievement Unlocked',
        ];

        return $titles[$type];
    }

    private function getNotificationMessage($type) {
        $messages = [
            'booking_reminder' => 'You have a lesson scheduled for tomorrow at 10:00 AM',
            'lesson_completed' => 'Congratulations! You completed your English lesson.',
            'new_course' => 'Check out our new IELTS preparation course!',
            'achievement' => 'You\'ve completed 10 lessons! Keep up the great work!',
        ];

        return $messages[$type];
    }
}
