
<?php
ini_set("display_errors", "1");
error_reporting(E_ALL);

session_start();

$errors = [];

$name = "";
$score = "";
$section = "";

if (!isset($_SESSION["students"])) {
    $_SESSION["students"] = [];
}

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $name = trim($_POST["name"] ?? "");
    $score = trim($_POST["score"] ?? "");
    $section = trim($_POST["section"] ?? "");

    // Validate student name
    if ($name === "") {
        $errors["name"] = "Name is required.";
    } elseif (mb_strlen($name) > 60) {
        $errors["name"] = "Name must not exceed 60 characters.";
    }

    // Validate score
    if ($score === "" || !is_numeric($score)) {
        $errors["score"] = "Score must be a number.";
    } elseif ($score < 0 || $score > 100) {
        $errors["score"] = "Score must be between 0 and 100.";
    }

    // Validate section
    if (!in_array($section, ["BSIT-3A", "BSIT-3B"], true)) {
        $errors["section"] = "Choose a valid section.";
    }

    // Save student if there are no errors
    if (!$errors) {
        $_SESSION["students"][] = [
            "name" => $name,
            "score" => $score,
            "section" => $section
        ];

        header("Location: class-list.php?saved=1");
        exit;
    }
}

$pageTitle = "Add Student";
require __DIR__ . "/header.php";
?>

<style>
    body {
        font-family: Arial, sans-serif;
        max-width: 600px;
        margin: 40px auto;
        padding: 20px;
    }

    label {
        display: block;
        margin-top: 15px;
    }

    input, select {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        box-sizing: border-box;
    }

    button {
        margin-top: 20px;
        padding: 10px 20px;
        cursor: pointer;
    }

    .err {
        color: #900;
        margin-top: 5px;
    }
</style>

<h2>Add Student</h2>

<form method="post">
    <label for="name">Student Name</label>
    <input
        type="text"
        id="name"
        name="name"
        maxlength="60"
        value="<?= htmlspecialchars($name, ENT_QUOTES, 'UTF-8') ?>"
        required
    >

    <?php if (isset($errors["name"])): ?>
        <p class="err"><?= htmlspecialchars($errors["name"]) ?></p>
    <?php endif; ?>

    <label for="score">Score</label>
    <input
        type="number"
        id="score"
        name="score"
        min="0"
        max="100"
        value="<?= htmlspecialchars($score, ENT_QUOTES, 'UTF-8') ?>"
        required
    >

    <?php if (isset($errors["score"])): ?>
        <p class="err"><?= htmlspecialchars($errors["score"]) ?></p>
    <?php endif; ?>

    <label for="section">Section</label>
    <select id="section" name="section" required>
        <option value="">Choose section</option>
        <option value="BSIT-3A" <?= $section === "BSIT-3A" ? "selected" : "" ?>>BSIT-3A</option>
        <option value="BSIT-3B" <?= $section === "BSIT-3B" ? "selected" : "" ?>>BSIT-3B</option>
    </select>

    <?php if (isset($errors["section"])): ?>
        <p class="err"><?= htmlspecialchars($errors["section"]) ?></p>
    <?php endif; ?>

    <button type="submit">Submit Student</button>
</form>

<?php require __DIR__ . "/footer.php"; ?>
