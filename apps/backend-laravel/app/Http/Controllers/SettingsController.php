<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;

class SettingsController extends Controller
{
    public function get()
    {
        $settings = [
            'site_name' => 'Telesa English',
            'timezone' => 'Asia/Ho_Chi_Minh',
        ];
        return response()->json($settings);
    }

    public function update(Request $request)
    {
        // For demo, just echo back.
        $validated = $request->validate([
            'site_name' => 'nullable|string',
            'timezone' => 'nullable|string',
        ]);
        return response()->json(array_merge([
            'site_name' => 'Telesa English',
            'timezone' => 'Asia/Ho_Chi_Minh',
        ], $validated));
    }
}


