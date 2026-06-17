<?php

declare(strict_types=1);

function start_session(): void
{
    if (session_status() === PHP_SESSION_NONE) {
        session_start();
    }
}

function require_login(): void
{
    start_session();
    if (empty($_SESSION['user'])) {
        header('Location: /login.php');
        exit;
    }
}

function login_user(array $user): void
{
    start_session();
    $_SESSION['user'] = $user;
}

function logout_user(): void
{
    start_session();
    session_destroy();
}

function current_user(): ?array
{
    start_session();
    return $_SESSION['user'] ?? null;
}
