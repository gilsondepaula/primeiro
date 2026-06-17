<?php

declare(strict_types=1);

$config = require __DIR__ . '/config.php';

$dsn = sprintf(
    'sqlsrv:Server=%s;Database=%s',
    $config['db']['host'],
    $config['db']['database']
);

$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
];

try {
    $pdo = new PDO($dsn, $config['db']['user'], $config['db']['password'], $options);
} catch (PDOException $exception) {
    http_response_code(500);
    echo 'Falha ao conectar no banco: ' . htmlspecialchars($exception->getMessage());
    exit;
}

return $pdo;
