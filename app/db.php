<?php
// Activar display de errores temporal para diagnostico
ini_set('display_errors', '1');
ini_set('display_startup_errors', '1');
error_reporting(E_ALL);

$host     = getenv('DB_HOST') ?: 'localhost';
$dbname   = getenv('DB_NAME') ?: 'tasksdb';
$user     = getenv('DB_USER') ?: 'adminuser';
$password = getenv('DB_PASSWORD') ?: '';

// Validar que la variable no sea la referencia sin resolver del Key Vault
if (str_starts_with($password, '@Microsoft.KeyVault')) {
    http_response_code(500);
    die('<h1>Error: Key Vault reference no resuelta</h1><p>DB_PASSWORD literal: ' . htmlspecialchars(substr($password, 0, 50)) . '...</p>');
}

try {
    $dsn = "mysql:host={$host};dbname={$dbname};charset=utf8mb4";
    $options = [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES   => false,
        PDO::MYSQL_ATTR_SSL_CA       => '/etc/ssl/certs/ca-certificates.crt',
        PDO::MYSQL_ATTR_SSL_VERIFY_SERVER_CERT => false,
    ];
    $pdo = new PDO($dsn, $user, $password, $options);
} catch (PDOException $e) {
    http_response_code(500);
    die('<h1>Error de conexion a MySQL</h1>'
        . '<p><b>Host:</b> ' . htmlspecialchars($host) . '</p>'
        . '<p><b>DB:</b> ' . htmlspecialchars($dbname) . '</p>'
        . '<p><b>User:</b> ' . htmlspecialchars($user) . '</p>'
        . '<p><b>Password (longitud):</b> ' . strlen($password) . ' chars</p>'
        . '<p><b>Error:</b> ' . htmlspecialchars($e->getMessage()) . '</p>');
}

// Crear tabla si no existe
$pdo->exec("
    CREATE TABLE IF NOT EXISTS tasks (
        id          INT AUTO_INCREMENT PRIMARY KEY,
        title       VARCHAR(255) NOT NULL,
        description TEXT,
        status      ENUM('pending','completed') DEFAULT 'pending',
        created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
");
