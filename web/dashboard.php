<?php

declare(strict_types=1);

require __DIR__ . '/auth.php';
require_login();

$pdo = require __DIR__ . '/database.php';
$user = current_user();

$queues = $pdo->query('SELECT id, name FROM queues WHERE is_active = 1 ORDER BY name')->fetchAll();

$queueFilter = $_GET['queue_id'] ?? '';
$params = [];
$ticketQuery = 'SELECT ur.id, ur.title, ur.status, ur.priority, ur.created_at, q.name AS queue_name '
    . 'FROM user_requests ur '
    . 'JOIN queues q ON q.id = ur.queue_id ';

if ($queueFilter !== '') {
    $ticketQuery .= 'WHERE ur.queue_id = :queue_id ';
    $params['queue_id'] = (int) $queueFilter;
}

$ticketQuery .= 'ORDER BY ur.created_at DESC';
$ticketStatement = $pdo->prepare($ticketQuery);
$ticketStatement->execute($params);
$tickets = $ticketStatement->fetchAll();
?>
<!doctype html>
<html lang="pt-br">
<head>
    <meta charset="utf-8">
    <title>Painel - Controle de Requisições</title>
    <link rel="stylesheet" href="/styles.css">
</head>
<body>
<div class="container">
    <header class="header">
        <h1>Painel de Chamados</h1>
        <div>
            <span><?php echo htmlspecialchars($user['name']); ?></span>
            <a href="/logout.php">Sair</a>
        </div>
    </header>

    <section class="card">
        <h2>Filtrar por fila</h2>
        <form method="get">
            <select name="queue_id">
                <option value="">Todas</option>
                <?php foreach ($queues as $queue): ?>
                    <option value="<?php echo (int) $queue['id']; ?>" <?php echo $queueFilter == $queue['id'] ? 'selected' : ''; ?>>
                        <?php echo htmlspecialchars($queue['name']); ?>
                    </option>
                <?php endforeach; ?>
            </select>
            <button type="submit">Filtrar</button>
        </form>
    </section>

    <section class="card">
        <h2>Abrir chamado</h2>
        <form method="post" action="/ticket_create.php">
            <label>Título
                <input type="text" name="title" required>
            </label>
            <label>Descrição
                <textarea name="description"></textarea>
            </label>
            <label>Prioridade
                <select name="priority">
                    <option value="normal">Normal</option>
                    <option value="alta">Alta</option>
                    <option value="urgente">Urgente</option>
                </select>
            </label>
            <label>Fila
                <select name="queue_id" required>
                    <?php foreach ($queues as $queue): ?>
                        <option value="<?php echo (int) $queue['id']; ?>">
                            <?php echo htmlspecialchars($queue['name']); ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </label>
            <button type="submit">Criar</button>
        </form>
    </section>

    <section class="card">
        <h2>Chamados recentes</h2>
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Título</th>
                    <th>Fila</th>
                    <th>Status</th>
                    <th>Prioridade</th>
                    <th>Abertura</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($tickets as $ticket): ?>
                    <tr>
                        <td><?php echo (int) $ticket['id']; ?></td>
                        <td><a href="/ticket.php?id=<?php echo (int) $ticket['id']; ?>">
                            <?php echo htmlspecialchars($ticket['title']); ?>
                        </a></td>
                        <td><?php echo htmlspecialchars($ticket['queue_name']); ?></td>
                        <td><?php echo htmlspecialchars($ticket['status']); ?></td>
                        <td><?php echo htmlspecialchars($ticket['priority']); ?></td>
                        <td><?php echo htmlspecialchars($ticket['created_at']); ?></td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </section>
</div>
</body>
</html>
