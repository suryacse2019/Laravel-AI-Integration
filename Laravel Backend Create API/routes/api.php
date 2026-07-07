<?php

use App\Http\Controllers\Api\ChatController;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\GeminiChatController;

// Route::post('/chat', [ChatController::class, 'send']);
Route::post('/chat', [GeminiChatController::class, 'send']);