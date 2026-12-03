<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Booking;
use App\Models\User;
use App\Models\Teacher;
use App\Models\Course;
use Illuminate\Support\Facades\DB;

class AdminMetricsController extends Controller
{
    /**
     * Get revenue metrics
     */
    public function revenue(Request $request)
    {
        // Check if user is admin
        if ($request->user()->role !== 'admin') {
            return response()->json(['error' => 'Unauthorized'], 403);
        }

        $revenue = Booking::where('status', 'completed')
            ->selectRaw("
                SUM(price) as total_revenue,
                COUNT(*) as total_bookings,
                AVG(price) as average_booking_value,
                to_char(created_at, 'YYYY-MM') as month
            ")
            ->groupByRaw("to_char(created_at, 'YYYY-MM')")
            ->orderByRaw("to_char(created_at, 'YYYY-MM')")
            ->get();

        $totalRevenue = Booking::where('status', 'completed')->sum('price');
        $thisMonthRevenue = Booking::where('status', 'completed')
            ->whereMonth('created_at', now()->month)
            ->whereYear('created_at', now()->year)
            ->sum('price');

        return response()->json([
            'total_revenue' => $totalRevenue,
            'this_month_revenue' => $thisMonthRevenue,
            'monthly_breakdown' => $revenue
        ]);
    }

    /**
     * Get teacher performance metrics
     */
    public function teacherPerformance(Request $request)
    {
        // Check if user is admin
        if ($request->user()->role !== 'admin') {
            return response()->json(['error' => 'Unauthorized'], 403);
        }

        $performance = Teacher::with('user')->get()->map(function($teacher) {
            $totalBookings = Booking::where('teacher_id', $teacher->user_id)->count();
            $completedBookings = Booking::where('teacher_id', $teacher->user_id)
                ->where('status', 'completed')->count();

            $teacher->total_bookings = $totalBookings;
            $teacher->completed_bookings = $completedBookings;
            $teacher->completion_rate = $totalBookings > 0
                ? round(($completedBookings / $totalBookings) * 100, 2)
                : 0;
            return $teacher;
        });

        return response()->json($performance);
    }

    /**
     * Get transaction details
     */
    public function transactions(Request $request)
    {
        // Check if user is admin
        if ($request->user()->role !== 'admin') {
            return response()->json(['error' => 'Unauthorized'], 403);
        }

        $transactions = Booking::with(['student', 'teacher', 'course'])
            ->orderBy('created_at', 'desc')
            ->paginate(20);

        return response()->json($transactions);
    }
}
