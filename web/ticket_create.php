<?php

declare(strict_types=1);

require __DIR__ . '/auth.php';
require_login();

$pdo = require __DIR__ . '/database.php';
$user = current_user();

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: /dashboard.php');
    exit;
}

$title = trim($_POST['title'] ?? '');
$description = trim($_POST['description'] ?? '');
$priority = $_POST['priority'] ?? 'normal';
$queueId = (int) ($_POST['queue_id'] ?? 0);

if ($title === '' || $queueId === 0) {
    header('Location: /dashboard.php');
    exit;
}

$statement = $pdo->prepare(
    'INSERT INTO user_requests (title, description, status, priority, requester_id, queue_id, created_at, updated_at) '
    . 'VALUES (:title, :description, :status, :priority, :requester_id, :queue_id, SYSUTCDATETIME(), SYSUTCDATETIME())'
);
$statement->execute([
    'title' => $title,
    'description' => $description,
    'status' => 'open',
    'priority' => $priority,
    'requester_id' => $user['id'],
    'queue_id' => $queueId,
]);

header('Location: /dashboard.php');
