<?php

declare(strict_types=1);

require __DIR__ . '/auth.php';

start_session();
$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $pdo = require __DIR__ . '/database.php';
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';

    $statement = $pdo->prepare('SELECT id, name, email, hashed_password, role FROM users WHERE email = :email');
    $statement->execute(['email' => $email]);
    $user = $statement->fetch();

    if ($user && password_verify($password, $user['hashed_password'])) {
        unset($user['hashed_password']);
        login_user($user);
        header('Location: /dashboard.php');
        exit;
    }

    $error = 'Credenciais inválidas.';
}
?>
<!doctype html>
<html lang="pt-br">
<head>
    <meta charset="utf-8">
    <title>Login - Controle de Requisições</title>
    <link rel="stylesheet" href="/styles.css">
</head>
<body>
<div class="container">
    <h1>Controle de Requisições</h1>
    <form method="post" class="card">
        <label>Email
            <input type="email" name="email" required>
        </label>
        <label>Senha
            <input type="password" name="password" required>
        </label>
        <?php if ($error): ?>
            <p class="error"><?php echo htmlspecialchars($error); ?></p>
        <?php endif; ?>
        <button type="submit">Entrar</button>
    </form>
</div>
</body>
</html>
