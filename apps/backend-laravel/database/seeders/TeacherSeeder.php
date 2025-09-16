<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\Teacher;

class TeacherSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Create demo users first
        $teacherUsers = [
            [
                'name' => 'Sarah Johnson',
                'email' => 'teacher@telesa.com',
                'password' => bcrypt('password'),
                'role' => 'teacher',
                'phone' => '+84 123 456 789',
                'date_of_birth' => '1985-03-15',
            ],
            [
                'name' => 'Michael Chen',
                'email' => 'michael.chen@telesa.com',
                'password' => bcrypt('password'),
                'role' => 'teacher',
                'phone' => '+84 987 654 321',
                'date_of_birth' => '1988-07-22',
            ],
            [
                'name' => 'Emily Rodriguez',
                'email' => 'emily.rodriguez@telesa.com',
                'password' => bcrypt('password'),
                'role' => 'teacher',
                'phone' => '+84 555 123 456',
                'date_of_birth' => '1990-11-08',
            ],
        ];

        foreach ($teacherUsers as $userData) {
            $user = User::updateOrCreate(
                ['email' => $userData['email']],
                $userData
            );

            // Create teacher profile
            Teacher::updateOrCreate(
                ['user_id' => $user->id],
                [
                    'specialization' => ['General English', 'Business English', 'IELTS'][array_rand(['General English', 'Business English', 'IELTS'])],
                    'bio' => 'Experienced English teacher with ' . rand(3, 10) . ' years of teaching experience.',
                    'hourly_rate' => rand(200000, 500000), // VND
                    'available_timeslots' => [
                        'monday' => ['09:00', '10:00', '14:00', '15:00'],
                        'tuesday' => ['09:00', '10:00', '14:00', '15:00'],
                        'wednesday' => ['09:00', '10:00', '14:00', '15:00'],
                        'thursday' => ['09:00', '10:00', '14:00', '15:00'],
                        'friday' => ['09:00', '10:00', '14:00', '15:00'],
                    ],
                    'rating' => round(rand(40, 50) / 10, 1), // 4.0 - 5.0
                    'total_reviews' => rand(20, 100),
                    'is_active' => true,
                ]
            );
        }
    }
}
