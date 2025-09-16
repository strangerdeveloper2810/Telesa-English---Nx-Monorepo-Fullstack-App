<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Course;
use App\Models\Lesson;
use App\Models\Progress;

class CourseController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $courses = Course::where('is_active', true)->get();
        return response()->json($courses);
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        $course = Course::findOrFail($id);
        return response()->json($course);
    }

    /**
     * Get lessons for a course
     */
    public function lessons(string $id)
    {
        $lessons = Lesson::where('course_id', $id)
            ->where('is_active', true)
            ->orderBy('order_index')
            ->get();

        return response()->json($lessons);
    }

    /**
     * Mark lesson as completed
     */
    public function completeLesson(Request $request)
    {
        $request->validate([
            'course_id' => 'required|exists:courses,id',
            'lesson_id' => 'required|exists:lessons,id',
            'score' => 'nullable|integer|min:0|max:100',
            'notes' => 'nullable|string'
        ]);

        $progress = Progress::updateOrCreate(
            [
                'user_id' => $request->user()->id,
                'course_id' => $request->course_id,
                'lesson_id' => $request->lesson_id,
            ],
            [
                'is_completed' => true,
                'score' => $request->score,
                'notes' => $request->notes,
                'completed_at' => now(),
            ]
        );

        return response()->json($progress);
    }

    /**
     * Get student's progress for all courses
     */
    public function studentProgress(Request $request)
    {
        $userId = $request->user()->id;

        // Get all courses with lessons and progress
        $courses = Course::where('is_active', true)
            ->with(['lessons' => function($query) {
                $query->where('is_active', true)->orderBy('order_index');
            }])
            ->get();

        $result = [];

        foreach ($courses as $course) {
            $totalLessons = $course->lessons->count();
            $completedLessons = Progress::where('user_id', $userId)
                ->where('course_id', $course->id)
                ->where('is_completed', true)
                ->count();

            $progressPercentage = $totalLessons > 0 ? round(($completedLessons / $totalLessons) * 100) : 0;

            // Get lesson progress details
            $lessonProgress = [];
            foreach ($course->lessons as $lesson) {
                $progress = Progress::where('user_id', $userId)
                    ->where('course_id', $course->id)
                    ->where('lesson_id', $lesson->id)
                    ->first();

                $lessonProgress[] = [
                    'lesson' => $lesson,
                    'is_completed' => $progress ? $progress->is_completed : false,
                    'score' => $progress ? $progress->score : null,
                    'completed_at' => $progress ? $progress->completed_at : null,
                ];
            }

            $result[] = [
                'course' => $course,
                'total_lessons' => $totalLessons,
                'completed_lessons' => $completedLessons,
                'progress_percentage' => $progressPercentage,
                'lesson_progress' => $lessonProgress,
            ];
        }

        return response()->json($result);
    }
}
