<?php
require_once 'db.php';

$stmt = $pdo->query("SELECT * FROM tasks ORDER BY created_at DESC");
$tasks = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Tareas · TFG Azure</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <header>
        <h1>📋 Gestión de tareas</h1>
        <p class="subtitle">TFG · Despliegue automatizado en Azure</p>
        <a href="crear.php" class="btn btn-primary">+ Nueva tarea</a>
    </header>

    <?php if (isset($_GET['msg'])): ?>
    <div class="alert alert-success"><?= htmlspecialchars($_GET['msg']) ?></div>
    <?php endif; ?>

    <div class="stats-bar">
        <span><?= count($tasks) ?> tareas</span>
        <span><?= count(array_filter($tasks, fn($t) => $t['status'] === 'completed')) ?> completadas</span>
        <span><?= count(array_filter($tasks, fn($t) => $t['status'] === 'pending')) ?> pendientes</span>
    </div>

    <table class="task-table">
        <thead>
            <tr>
                <th>ESTADO</th>
                <th>TÍTULO</th>
                <th>CREADA</th>
                <th>ACCIONES</th>
            </tr>
        </thead>
        <tbody>
        <?php if (empty($tasks)): ?>
            <tr>
                <td colspan="4" class="empty">No hay tareas aún. ¡Crea la primera!</td>
            </tr>
        <?php else: ?>
            <?php foreach ($tasks as $task): ?>
            <tr class="<?= $task['status'] === 'completed' ? 'completed' : '' ?>">
                <td class="status-cell">
                    <?= $task['status'] === 'completed' ? '✅' : '⏳' ?>
                </td>
                <td>
                    <strong><?= htmlspecialchars($task['title']) ?></strong>
                    <?php if ($task['description']): ?>
                    <p class="desc"><?= htmlspecialchars($task['description']) ?></p>
                    <?php endif; ?>
                </td>
                <td class="date-cell"><?= date('d/m/Y H:i', strtotime($task['created_at'])) ?></td>
                <td class="actions-cell">
                    <a href="editar.php?id=<?= $task['id'] ?>" class="btn btn-sm btn-edit">Editar</a>
                    <a href="borrar.php?id=<?= $task['id'] ?>"
                       onclick="return confirm('¿Borrar esta tarea?')"
                       class="btn btn-sm btn-delete">Borrar</a>
                </td>
            </tr>
            <?php endforeach; ?>
        <?php endif; ?>
        </tbody>
    </table>
</div>
</body>
</html>
