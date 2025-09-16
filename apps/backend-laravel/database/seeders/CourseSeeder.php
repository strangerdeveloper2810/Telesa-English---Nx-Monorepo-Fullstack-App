<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Course;
use App\Models\Lesson;

class CourseSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $courses = [
            [
                'title' => 'General English - Beginner',
                'description' => 'Perfect for beginners who want to learn basic English conversation skills.',
                'level' => 'Beginner',
                'category' => 'General English',
                'total_lessons' => 10,
                'price' => 200000, // VND
                'duration_per_lesson' => '60',
                'image_url' => 'https://via.placeholder.com/300x200?text=Beginner+English',
                'is_active' => true,
            ],
            [
                'title' => 'Business English - Intermediate',
                'description' => 'Learn professional English for business communication and workplace success.',
                'level' => 'Intermediate',
                'category' => 'Business English',
                'total_lessons' => 15,
                'price' => 300000, // VND
                'duration_per_lesson' => '60',
                'image_url' => 'https://via.placeholder.com/300x200?text=Business+English',
                'is_active' => true,
            ],
            [
                'title' => 'IELTS Preparation',
                'description' => 'Comprehensive IELTS preparation course covering all four skills.',
                'level' => 'Advanced',
                'category' => 'IELTS',
                'total_lessons' => 20,
                'price' => 400000, // VND
                'duration_per_lesson' => '90',
                'image_url' => 'https://via.placeholder.com/300x200?text=IELTS+Prep',
                'is_active' => true,
            ],
            [
                'title' => 'Conversational English',
                'description' => 'Improve your speaking and listening skills through interactive conversations.',
                'level' => 'Intermediate',
                'category' => 'General English',
                'total_lessons' => 12,
                'price' => 250000, // VND
                'duration_per_lesson' => '45',
                'image_url' => 'https://via.placeholder.com/300x200?text=Conversation',
                'is_active' => true,
            ],
        ];

        foreach ($courses as $courseData) {
            $course = Course::create($courseData);

            // Create lessons for each course
            for ($i = 1; $i <= $courseData['total_lessons']; $i++) {
                Lesson::create([
                    'course_id' => $course->id,
                    'title' => "Lesson {$i}: " . $this->getLessonTitle($courseData['category'], $i),
                    'description' => "This is lesson {$i} of the {$courseData['title']} course.",
                    'content' => "Lesson content for lesson {$i}...",
                    'order_index' => $i,
                    'video_url' => "https://example.com/video/{$course->id}/{$i}",
                    'materials' => [
                        'worksheet' => "https://example.com/worksheet/{$course->id}/{$i}.pdf",
                        'homework' => "https://example.com/homework/{$course->id}/{$i}.pdf",
                    ],
                    'duration_minutes' => (int)$courseData['duration_per_lesson'],
                    'is_active' => true,
                ]);
            }
        }
    }

    private function getLessonTitle($category, $lessonNumber)
    {
        $titles = [
            'General English' => [
                'Greetings and Introductions',
                'Numbers and Time',
                'Family and Friends',
                'Daily Routines',
                'Food and Drinks',
                'Shopping',
                'Transportation',
                'Weather and Seasons',
                'Hobbies and Interests',
                'Travel and Vacations',
            ],
            'Business English' => [
                'Business Introductions',
                'Email Writing',
                'Phone Calls',
                'Meetings and Presentations',
                'Negotiations',
                'Customer Service',
                'Project Management',
                'Financial Terms',
                'Marketing and Sales',
                'Leadership Skills',
            ],
            'IELTS' => [
                'Reading Strategies',
                'Listening Skills',
                'Writing Task 1',
                'Writing Task 2',
                'Speaking Part 1',
                'Speaking Part 2',
                'Speaking Part 3',
                'Vocabulary Building',
                'Grammar Review',
                'Practice Tests',
            ],
        ];

        $categoryTitles = $titles[$category] ?? $titles['General English'];
        return $categoryTitles[($lessonNumber - 1) % count($categoryTitles)];
    }
}
