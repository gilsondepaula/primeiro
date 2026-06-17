<?php

declare(strict_types=1);

function env(string $key, ?string $default = null): ?string
{
    $value = getenv($key);
    if ($value === false || $value === '') {
        return $default;
    }
    return $value;
}

return [
    'db' => [
        'host' => env('DB_HOST', 'localhost'),
        'database' => env('DB_NAME', 'primeiro'),
        'user' => env('DB_USER', 'sa'),
        'password' => env('DB_PASSWORD', 'YourStrong!Passw0rd'),
    ],
];
