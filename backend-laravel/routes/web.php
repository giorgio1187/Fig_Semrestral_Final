<?php

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

// NOTE: keep web routes that must be protected behind explicit middleware
// e.g. Route::middleware(['auth'])->get('/dashboard', fn() => view('dashboard'));
