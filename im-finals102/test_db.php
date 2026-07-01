<?php
// Simple DB connectivity/test script for troubleshooting localhost
// Place this file in the project root and open http://localhost/finals/test_db.php

require_once __DIR__ . '/config.php';
header('Content-Type: text/plain');

if (!isset($conn) || !($conn instanceof mysqli)) {
    echo "config.php did not provide a valid \$conn. Trying fallback connect...\n";
    $host = defined('DB_HOST') ? DB_HOST : '127.0.0.1';
    $user = defined('DB_USER') ? DB_USER : 'root';
    $pass = defined('DB_PASS') ? DB_PASS : '';
    $db   = defined('DB_NAME') ? DB_NAME : 'finals';

    $conn = @mysqli_connect($host, $user, $pass, $db);
    if (!$conn) {
        echo "Direct connect failed: " . mysqli_connect_error() . "\n";
        exit(1);
    } else {
        echo "Connected via fallback: $host/$db as $user\n";
    }
} else {
    echo "Using \$conn from config.php\n";
}

if (!mysqli_select_db($conn, 'finals')) {
    echo "Database 'finals' not found: " . mysqli_error($conn) . "\n";
} else {
    echo "Database 'finals' exists and selected.\n";
}

$result = mysqli_query($conn, 'SELECT 1');
if ($result) {
    echo "Simple query OK.\n";
} else {
    echo "Simple query failed: " . mysqli_error($conn) . "\n";
}

?>
