<?php
require_once 'db.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $title       = trim($_POST['title'] ?? '');
    $description = trim($_POST['description'] ?? '');
    $status      = in_array($_POST['status'] ?? '', ['pending', 'completed']) ? $_POST['status'] : 'pending';

    if ($title === '') {
        $error = 'El título es obligatorio.';
    } else {
        $stmt = $pdo->prepare("INSERT INTO tasks (title, description, status) VALUES (?, ?, ?)");
        $stmt->execute([$title, $description, $status]);
        header('Location: index.php?msg=Tarea+creada+correctamente');
        exit;
    }
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Nueva tarea · TFG Azure</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <header>
        <h1>📋 Nueva tarea</h1>
        <a href="index.php" class="btn btn-secondary">← Volver</a>
    </header>

    <?php if (!empty($error)): ?>
    <div class="alert alert-error"><?= htmlspecialchars($error) ?></div>
    <?php endif; ?>

    <form method="post" class="task-form">
        <div class="form-group">
            <label for="title">Título *</label>
            <input type="text" id="title" name="title" required
                   value="<?= htmlspecialchars($_POST['title'] ?? '') ?>">
        </div>
        <div class="form-group">
            <label for="description">Descripción</label>
            <textarea id="description" name="description" rows="3"><?= htmlspecialchars($_POST['description'] ?? '') ?></textarea>
        </div>
        <div class="form-group">
            <label for="status">Estado</label>
            <select id="status" name="status">
                <option value="pending">⏳ Pendiente</option>
                <option value="completed">✅ Completada</option>
            </select>
        </div>
        <div class="form-actions">
            <button type="submit" class="btn btn-primary">Crear tarea</button>
            <a href="index.php" class="btn btn-secondary">Cancelar</a>
        </div>
    </form>
</div>
</body>
</html>
