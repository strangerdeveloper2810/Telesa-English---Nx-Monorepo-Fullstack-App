<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;

class DocumentController extends Controller
{
    public function index()
    {
        // Demo static docs; replace with DB storage later
        $docs = [
            ['id' => 1, 'title' => 'IELTS Writing Tips', 'url' => 'https://example.com/ielts-writing.pdf'],
            ['id' => 2, 'title' => 'Business Email Templates', 'url' => 'https://example.com/business-emails.pdf'],
        ];
        return response()->json($docs);
    }
}


