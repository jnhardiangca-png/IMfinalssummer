<?php
// Shared header for the app (copied)
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nesh Beauty & Fashion Corner</title>
    <link rel="stylesheet" href="/im-finals102/assets/style.css">
</head>
<body>
<div class="container">
    <header class="topbar">
        <h1>Nesh Beauty & Fashion Corner</h1>
        <nav>
            <?php if (function_exists('isLoggedIn') && isLoggedIn()): ?>
                <a href="dashboard.php">Dashboard</a>
                <a href="products.php">Products</a>
                <a href="reports.php">Reports</a>
                <?php if (isset($_SESSION['role']) && $_SESSION['role'] === 'admin'): ?>
                    <a href="suppliers.php">Suppliers</a>
                    <a href="users.php">Users</a>
                <?php endif; ?>
                <a href="logout.php">Logout</a>
            <?php else: ?>
                <a href="index.php">Home</a>
                <a href="login.php">Login</a>
                <a href="register.php">Register</a>
            <?php endif; ?>
        </nav>
    </header>

    <?php if (!empty($_SESSION['flash_success'])): ?>
        <div class="alert success"><?php echo htmlspecialchars($_SESSION['flash_success'], ENT_QUOTES, 'UTF-8'); ?></div>
        <?php unset($_SESSION['flash_success']); ?>
    <?php endif; ?>

    <?php if (!empty($_SESSION['flash_error'])): ?>
        <div class="alert error"><?php echo htmlspecialchars($_SESSION['flash_error'], ENT_QUOTES, 'UTF-8'); ?></div>
        <?php unset($_SESSION['flash_error']); ?>
    <?php endif; ?>

    <main>