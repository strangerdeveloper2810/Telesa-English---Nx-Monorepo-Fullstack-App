<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;

class CertificateController extends Controller
{
    public function index()
    {
        $certs = [
            ['id' => 1, 'name' => 'IELTS Band 7+', 'student' => 'Sarah Johnson', 'issued_at' => now()->subDays(10)],
            ['id' => 2, 'name' => 'Business Communication', 'student' => 'Michael Chen', 'issued_at' => now()->subDays(30)],
        ];
        return response()->json($certs);
    }
}


