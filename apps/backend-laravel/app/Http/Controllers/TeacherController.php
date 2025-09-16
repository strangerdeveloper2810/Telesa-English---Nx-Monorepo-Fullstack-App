<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Teacher;
use App\Models\User;

class TeacherController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $teachers = Teacher::with('user')
            ->where('is_active', true)
            ->get();

        return response()->json($teachers);
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        $teacher = Teacher::with('user')->findOrFail($id);
        return response()->json($teacher);
    }

    /**
     * Get available timeslots for a teacher
     */
    public function timeslots(string $id)
    {
        $teacher = Teacher::findOrFail($id);
        $timeslots = $teacher->available_timeslots ?? [];

        return response()->json([
            'teacher_id' => $id,
            'available_timeslots' => $timeslots
        ]);
    }
}
