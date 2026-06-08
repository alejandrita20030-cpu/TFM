<?php
require_once 'db.php';

$id = (int)($_GET['id'] ?? 0);
$stmt = $pdo->prepare("SELECT * FROM tasks WHERE id = ?");
$stmt->execute([$id]);
$task = $stmt->fetch();

if (!$task) {
    header('Location: index.php');
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $title       = trim($_POST['title'] ?? '');
    $description = trim($_POST['description'] ?? '');
    $status      = in_array($_POST['status'] ?? '', ['pending', 'completed']) ? $_POST['status'] : 'pending';

    if ($title === '') {
        $error = 'El título es obligatorio.';
    } else {
        $stmt = $pdo->prepare("UPDATE tasks SET title=?, description=?, status=? WHERE id=?");
        $stmt->execute([$title, $description, $status, $id]);
        header('Location: index.php?msg=Tarea+actualizada+correctamente');
        exit;
    }
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Editar tarea · TFG Azure</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <header>
        <h1>📋 Editar tarea</h1>
        <a href="index.php" class="btn btn-secondary">← Volver</a>
    </header>

    <?php if (!empty($error)): ?>
    <div class="alert alert-error"><?= htmlspecialchars($error) ?></div>
    <?php endif; ?>

    <form method="post" class="task-form">
        <div class="form-group">
            <label for="title">Título *</label>
            <input type="text" id="title" name="title" required
                   value="<?= htmlspecialchars($_POST['title'] ?? $task['title']) ?>">
        </div>
        <div class="form-group">
            <label for="description">Descripción</label>
            <textarea id="description" name="description" rows="3"><?= htmlspecialchars($_POST['description'] ?? $task['description']) ?></textarea>
        </div>
        <div class="form-group">
            <label for="status">Estado</label>
            <select id="status" name="status">
                <option value="pending"  <?= ($task['status'] === 'pending')   ? 'selected' : '' ?>>⏳ Pendiente</option>
                <option value="completed"<?= ($task['status'] === 'completed') ? 'selected' : '' ?>>✅ Completada</option>
            </select>
        </div>
        <div class="form-actions">
            <button type="submit" class="btn btn-primary">Guardar cambios</button>
            <a href="index.php" class="btn btn-secondary">Cancelar</a>
        </div>
    </form>
</div>
</body>
</html>
