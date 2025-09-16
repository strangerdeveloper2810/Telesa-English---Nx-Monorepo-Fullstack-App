<?php
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\TeacherController;
use App\Http\Controllers\BookingController;
use App\Http\Controllers\CourseController;
use App\Http\Controllers\AdminMetricsController;
use App\Http\Controllers\NotificationController;

Route::get('/ping', fn() => response()->json(['pong'=>true]));

Route::post('/auth/login', [AuthController::class, 'login']);
Route::post('/auth/register', [AuthController::class, 'register']);

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/me', [AuthController::class, 'me']);
    Route::get('/teachers', [TeacherController::class, 'index']);
    Route::get('/teachers/{id}', [TeacherController::class, 'show']);
    Route::get('/teachers/{id}/timeslots', [TeacherController::class, 'timeslots']);
    Route::get('/courses', [CourseController::class, 'index']);
    Route::get('/courses/{id}', [CourseController::class, 'show']);
    Route::get('/courses/{id}/lessons', [CourseController::class, 'lessons']);
    Route::post('/progress/lesson-complete', [CourseController::class, 'completeLesson']);
    Route::post('/bookings', [BookingController::class, 'store']);
    Route::get('/bookings', [BookingController::class, 'mine']);
    Route::post('/bookings/{id}/cancel', [BookingController::class, 'cancel']);
    Route::get('/notifications', [NotificationController::class, 'index']);
    Route::post('/notifications', [NotificationController::class, 'store']);
    Route::post('/notifications/{id}/read', [NotificationController::class, 'markRead']);
    Route::get('/admin/metrics/revenue', [AdminMetricsController::class, 'revenue']);
    Route::get('/admin/metrics/teacher-performance', [AdminMetricsController::class, 'teacherPerformance']);
    Route::get('/admin/transactions', [AdminMetricsController::class, 'transactions']);
});
