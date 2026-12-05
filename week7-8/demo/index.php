<?php
require __DIR__ . "/db.php";

$errors = [];
$name = "";
$email = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $name = trim($_POST["name"] ?? "");
    $email = trim($_POST["email"] ?? "");

    if ($name === "") {
        $errors[] = "Name is required.";
    } elseif (mb_strlen($name) > 100) {
        $errors[] = "Name must be 100 characters or fewer.";
    }

    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Enter a valid email.";
    } elseif (mb_strlen($email) > 150) {
        $errors[] = "Email must be 150 characters or fewer.";
    }

    if (!$errors) {
        $stmt = $pdo->prepare(
            "INSERT INTO students (name, email) VALUES (?, ?)"
        );
        $stmt->execute([$name, $email]);

        header("Location: index.php?saved=1");
        exit;
    }
}

$students = $pdo->query(
    "SELECT id, name, email FROM students ORDER BY id DESC"
)->fetchAll();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Students</title>
</head>
<body>

    <h1>Add a Student</h1>

    <?php if (isset($_GET["saved"])): ?>
        <p>Student saved successfully.</p>
    <?php endif; ?>

    <?php foreach ($errors as $err): ?>
        <p><?= htmlspecialchars($err) ?></p>
    <?php endforeach; ?>

    <form method="post">
        <p>
            <label for="name">Name</label>
            <input
                type="text"
                id="name"
                name="name"
                value="<?= htmlspecialchars($name) ?>"
                maxlength="100"
                required
            >
        </p>

        <p>
            <label for="email">Email</label>
            <input
                type="email"
                id="email"
                name="email"
                value="<?= htmlspecialchars($email) ?>"
                maxlength="150"
                required
            >
        </p>

        <button type="submit">Save</button>
    </form>

    <h2>All Students</h2>

    <?php if (!$students): ?>
        <p>No students yet.</p>
    <?php else: ?>
        <ul>
            <?php foreach ($students as $s): ?>
                <li>
                    <?= htmlspecialchars($s["name"]) ?>
                    (<?= htmlspecialchars($s["email"]) ?>)
                </li>
            <?php endforeach; ?>
        </ul>
    <?php endif; ?>

</body>
</html>