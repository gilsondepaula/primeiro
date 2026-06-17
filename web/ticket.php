<?php

declare(strict_types=1);

require __DIR__ . '/auth.php';
require_login();

$pdo = require __DIR__ . '/database.php';
$user = current_user();

$ticketId = (int) ($_GET['id'] ?? 0);
if ($ticketId === 0) {
    header('Location: /dashboard.php');
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $message = trim($_POST['message'] ?? '');
    if ($message !== '') {
        $statement = $pdo->prepare(
            'INSERT INTO request_updates (request_id, author_id, message, created_at) '
            . 'VALUES (:request_id, :author_id, :message, SYSUTCDATETIME())'
        );
        $statement->execute([
            'request_id' => $ticketId,
            'author_id' => $user['id'],
            'message' => $message,
        ]);
    }
}

$statement = $pdo->prepare(
    'SELECT ur.*, q.name AS queue_name FROM user_requests ur '
    . 'JOIN queues q ON q.id = ur.queue_id WHERE ur.id = :id'
);
$statement->execute(['id' => $ticketId]);
$ticket = $statement->fetch();

if (!$ticket) {
    header('Location: /dashboard.php');
    exit;
}

$updatesStatement = $pdo->prepare(
    'SELECT ru.message, ru.created_at, u.name AS author_name '
    . 'FROM request_updates ru '
    . 'JOIN users u ON u.id = ru.author_id '
    . 'WHERE ru.request_id = :id ORDER BY ru.created_at DESC'
);
$updatesStatement->execute(['id' => $ticketId]);
$updates = $updatesStatement->fetchAll();
?>
<!doctype html>
<html lang="pt-br">
<head>
    <meta charset="utf-8">
    <title>Chamado #<?php echo (int) $ticket['id']; ?></title>
    <link rel="stylesheet" href="/styles.css">
</head>
<body>
<div class="container">
    <header class="header">
        <h1>Chamado #<?php echo (int) $ticket['id']; ?></h1>
        <a href="/dashboard.php">Voltar</a>
    </header>

    <section class="card">
        <h2><?php echo htmlspecialchars($ticket['title']); ?></h2>
        <p><strong>Fila:</strong> <?php echo htmlspecialchars($ticket['queue_name']); ?></p>
        <p><strong>Status:</strong> <?php echo htmlspecialchars($ticket['status']); ?></p>
        <p><strong>Prioridade:</strong> <?php echo htmlspecialchars($ticket['priority']); ?></p>
        <p><strong>Descrição:</strong> <?php echo nl2br(htmlspecialchars($ticket['description'] ?? '')); ?></p>
        <p><strong>Abertura:</strong> <?php echo htmlspecialchars($ticket['created_at']); ?></p>
    </section>

    <section class="card">
        <h2>Atualizações</h2>
        <form method="post">
            <label>Adicionar nota
                <textarea name="message" required></textarea>
            </label>
            <button type="submit">Salvar</button>
        </form>
        <ul class="updates">
            <?php foreach ($updates as $update): ?>
                <li>
                    <strong><?php echo htmlspecialchars($update['author_name']); ?></strong>
                    <span><?php echo htmlspecialchars($update['created_at']); ?></span>
                    <p><?php echo nl2br(htmlspecialchars($update['message'])); ?></p>
                </li>
            <?php endforeach; ?>
        </ul>
    </section>
</div>
</body>
</html>
