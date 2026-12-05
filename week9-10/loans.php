
<?php
require __DIR__ . "/db.php";

$stmt = $pdo->prepare(
    "SELECT m.name, l.book_title, l.due_date
     FROM loans l
     JOIN members m ON m.id = l.member_id
     WHERE l.due_date >= ?
     ORDER BY m.name, l.due_date"
);

$stmt->execute(["2026-01-01"]);
$loans = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loans</title>
</head>
<body>
    <h1>Library Loans</h1>

    <?php if (!$loans): ?>
        <p>No loans found.</p>
    <?php else: ?>
        <table border="1" cellpadding="6">
            <thead>
                <tr>
                    <th>Member</th>
                    <th>Book</th>
                    <th>Due</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($loans as $loan): ?>
                    <tr>
                        <td><?= htmlspecialchars($loan["name"], ENT_QUOTES, "UTF-8") ?></td>
                        <td><?= htmlspecialchars($loan["book_title"], ENT_QUOTES, "UTF-8") ?></td>
                        <td><?= htmlspecialchars($loan["due_date"], ENT_QUOTES, "UTF-8") ?></td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php endif; ?>
</body>
</html>
