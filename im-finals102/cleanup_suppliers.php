<?php
require_once __DIR__ . '/config.php';

$logFile = __DIR__ . '/logs/cleanup_suppliers.log';
@mkdir(dirname($logFile), 0755, true);

$result = mysqli_query($conn, "SELECT LOWER(TRIM(supplier_name)) AS norm, GROUP_CONCAT(id ORDER BY id ASC) AS ids, COUNT(*) AS c FROM suppliers GROUP BY norm HAVING c > 1");
if (!$result) {
    echo "Query failed: " . mysqli_error($conn);
    exit(1);
}

$merged = 0;
mysqli_begin_transaction($conn);
try {
    while ($row = mysqli_fetch_assoc($result)) {
        $ids = array_map('intval', explode(',', $row['ids']));
        if (count($ids) < 2) {
            continue;
        }

        $keepId = array_shift($ids);
        foreach ($ids as $dupId) {
            $stmt = mysqli_prepare($conn, 'UPDATE products SET supplier_id = ? WHERE supplier_id = ?');
            mysqli_stmt_bind_param($stmt, 'ii', $keepId, $dupId);
            mysqli_stmt_execute($stmt);
            mysqli_stmt_close($stmt);
        }

        $deleteIds = implode(',', $ids);
        mysqli_query($conn, "DELETE FROM suppliers WHERE id IN ($deleteIds)");

        file_put_contents($logFile, date('c') . " KEEP=$keepId DELETE=$deleteIds\n", FILE_APPEND);
        $merged++;
    }

    mysqli_commit($conn);
    echo "Duplicate supplier cleanup complete. Merged groups: $merged\n";
    echo "Log written to: $logFile\n";
} catch (Exception $e) {
    mysqli_rollback($conn);
    echo "Cleanup failed: " . $e->getMessage();
    exit(1);
}
