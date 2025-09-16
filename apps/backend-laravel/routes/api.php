<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\TeacherController;
use App\Http\Controllers\CourseController;
use App\Http\Controllers\BookingController;
use App\Http\Controllers\NotificationController;
use App\Http\Controllers\AdminMetricsController;
use App\Http\Controllers\StudentController;
use App\Http\Controllers\DocumentController;
use App\Http\Controllers\CertificateController;
use App\Http\Controllers\SettingsController;

Route::middleware("api")->group(function () {
    Route::get("/ping", fn() => response()->json(["pong" => true]));

    Route::post("/auth/login", [AuthController::class, "login"]);
    Route::post("/auth/register", [AuthController::class, "register"]);

    Route::middleware("auth:sanctum")->group(function () {
        Route::get("/me", [AuthController::class, "me"]);

        // Teachers
        Route::get("/teachers", [TeacherController::class, "index"]);
        Route::get("/teachers/{id}", [TeacherController::class, "show"]);
        Route::get("/teachers/{id}/timeslots", [TeacherController::class, "timeslots"]);

        // Courses
        Route::get("/courses", [CourseController::class, "index"]);
        Route::get("/courses/{id}", [CourseController::class, "show"]);
        Route::get("/courses/{id}/lessons", [CourseController::class, "lessons"]);
        Route::get("/student/progress", [CourseController::class, "studentProgress"]);
        Route::post("/progress/lesson-complete", [CourseController::class, "completeLesson"]);

        // Bookings
        Route::post("/bookings", [BookingController::class, "store"]);
        Route::post("/bookings/create", [BookingController::class, "createBooking"]);
        Route::get("/bookings", [BookingController::class, "mine"]);
        Route::get("/bookings/available-slots/{teacherId}", [BookingController::class, "availableSlots"]);
        Route::post("/bookings/{id}/cancel", [BookingController::class, "cancel"]);
        Route::put("/bookings/{id}/confirm", [BookingController::class, "confirm"]);
        Route::put("/bookings/{id}/complete", [BookingController::class, "complete"]);

        // Teacher specific routes
        Route::get("/teacher/bookings", [BookingController::class, "teacherBookings"]);
        Route::post("/teacher/bookings/{id}/confirm", [BookingController::class, "confirm"]);
        Route::post("/teacher/bookings/{id}/cancel", [BookingController::class, "cancel"]);

        // Notifications
        Route::get("/notifications", [NotificationController::class, "index"]);
        Route::post("/notifications", [NotificationController::class, "store"]);
        Route::post("/notifications/{id}/read", [NotificationController::class, "markRead"]);

        // Admin Metrics
        Route::get("/admin/metrics/revenue", [AdminMetricsController::class, "revenue"]);
        Route::get("/admin/metrics/teacher-performance", [AdminMetricsController::class, "teacherPerformance"]);
        Route::get("/admin/transactions", [AdminMetricsController::class, "transactions"]);

        // Students (demo)
        Route::get('/students', [StudentController::class, 'index']);

        // Documents (demo)
        Route::get('/documents', [DocumentController::class, 'index']);

        // Certificates (demo)
        Route::get('/certificates', [CertificateController::class, 'index']);

        // Settings (demo)
        Route::get('/settings', [SettingsController::class, 'get']);
        Route::post('/settings', [SettingsController::class, 'update']);
    });
});
