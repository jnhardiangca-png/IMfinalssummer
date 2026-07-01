<?php
require_once __DIR__ . '/config.php';

$mapping = [
    'admin' => 'password1',
    'staff1' => 'password2',
    'staff2' => 'password3',
    'staff3' => 'password4',
    'staff4' => 'password5',
    'staff5' => 'password6',
    'staff6' => 'password7',
    'staff7' => 'password8',
    'staff8' => 'password9',
    'staff9' => 'password10',
];

if (!isset($conn) || !($conn instanceof mysqli)) {
    fwrite(STDERR, "Database connection \$conn is not available or invalid.\n");
    exit(1);
}

$stmt = mysqli_prepare($conn, 'UPDATE users SET password_hash = ? WHERE username = ?');
if (!$stmt) {
    fwrite(STDERR, "Prepare failed: " . mysqli_error($conn) . "\n");
    exit(1);
}

foreach ($mapping as $username => $plain) {
    $hash = password_hash($plain, PASSWORD_DEFAULT);
    mysqli_stmt_bind_param($stmt, 'ss', $hash, $username);
    if (!mysqli_stmt_execute($stmt)) {
        fwrite(STDERR, "Failed to update $username: " . mysqli_stmt_error($stmt) . "\n");
        continue;
    }

    $affected = mysqli_stmt_affected_rows($stmt);
    if ($affected > 0) {
        echo "Updated $username\n";
    } else {
        echo "No rows changed for $username (maybe user not found)\n";
    }
}

mysqli_stmt_close($stmt);
echo "Done\n";