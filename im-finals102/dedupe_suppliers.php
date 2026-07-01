<?php
require_once __DIR__ . '/config.php';

$logFile = __DIR__ . '/logs/dedupe_suppliers.log';
@mkdir(dirname($logFile), 0755, true);

$dupsRes = mysqli_query($conn, "SELECT LOWER(TRIM(supplier_name)) AS norm, COUNT(*) AS c FROM suppliers GROUP BY norm HAVING c > 1");
$merged = 0;

if (!$dupsRes) {
    echo "Query failed: " . mysqli_error($conn) . "\n";
    exit(1);
}

mysqli_begin_transaction($conn);
try {
    while ($g = mysqli_fetch_assoc($dupsRes)) {
        $norm = $g['norm'];
        $rowsRes = mysqli_query($conn, "SELECT id, supplier_name FROM suppliers WHERE LOWER(TRIM(supplier_name)) = '" . mysqli_real_escape_string($conn, $norm) . "' ORDER BY id ASC");
        $rows = mysqli_fetch_all($rowsRes, MYSQLI_ASSOC);
        if (count($rows) < 2) continue;

        $keep = array_shift($rows);
        $keepId = (int) $keep['id'];
        $deletedIds = [];

        foreach ($rows as $r) {
            $dupId = (int) $r['id'];
            // Re-point products to the kept supplier id
            $stmt = mysqli_prepare($conn, 'UPDATE products SET supplier_id = ? WHERE supplier_id = ?');
            mysqli_stmt_bind_param($stmt, 'ii', $keepId, $dupId);
            mysqli_stmt_execute($stmt);
            mysqli_stmt_close($stmt);

            $deletedIds[] = $dupId;
        }

        if (!empty($deletedIds)) {
            $ids = implode(',', array_map('intval', $deletedIds));
            mysqli_query($conn, "DELETE FROM suppliers WHERE id IN ($ids)");
        }

        $merged++;
        file_put_contents($logFile, date('c') . " MERGED norm=$norm keep={$keepId} deleted=" . implode('|', $deletedIds) . "\n", FILE_APPEND);
    }

    mysqli_commit($conn);
    echo "Merged groups: $merged\n";
    echo "Log: $logFile\n";
} catch (Exception $e) {
    mysqli_rollback($conn);
    echo "Error: " . $e->getMessage() . "\n";
    exit(1);
}

?>
