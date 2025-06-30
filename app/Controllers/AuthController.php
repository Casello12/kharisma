<?php

namespace App\Controllers;

class AuthController extends BaseController
{
    public function login(): string
    {
        return view('Auth\login');
    }

    public function register(): string
    {
        return view('Auth\register');
    }
}