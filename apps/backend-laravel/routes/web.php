<?php

use Illuminate\Support\Facades\Route;

// Simple redirect to API docs or frontend
Route::get('/', function () {
    return response()->json([
        'message' => 'Telesa English API',
        'version' => '1.0.0',
        'docs' => '/api/documentation'
    ]);
});

// Health check
Route::get('/health', function () {
    return response()->json(['status' => 'ok']);
});
