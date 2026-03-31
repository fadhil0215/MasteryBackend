<?php

use Illuminate\Support\Facades\Route;

// Stub login route to prevent redirect loop
Route::post('/login', function () {
    return response()->json(['message' => 'Use /api/login'], 400);
})->name('login');

Route::get('/', function () {
    return view('welcome');
});
