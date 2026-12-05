
<?php
ini_set("display_errors", "1");
error_reporting(E_ALL);

session_start();

$students = $_SESSION["students"] ?? [];

$pageTitle = "Class List";
require __DIR__ . "/header.php";
?>

<style>
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 15px;
    }

    th, td {
        border: 1px solid #ccc;
        padding: 10px;
        text-align: left;
    }

    th {
        background-color: #f2f2f2;
    }

    .success {
        color: green;
        margin: 15px 0;
    }
</style>

<h2>Class List</h2>

<?php if (isset($_GET["saved"]) && $_GET["saved"] === "1"): ?>
    <p class="success">Student saved successfully!</p>
<?php endif; ?>

<p><a href="add-student.php">Add Another Student</a></p>

<?php if (empty($students)): ?>
    <p>No students have been added yet.</p>
<?php else: ?>

    <table>
        <thead>
            <tr>
                <th>Student Name</th>
                <th>Score</th>
                <th>Section</th>
            </tr>
        </thead>

        <tbody>
            <?php foreach ($students as $student): ?>
                <tr>
                    <td><?= htmlspecialchars($student["name"], ENT_QUOTES, "UTF-8") ?></td>
                    <td><?= htmlspecialchars((string) $student["score"], ENT_QUOTES, "UTF-8") ?></td>
                    <td><?= htmlspecialchars($student["section"], ENT_QUOTES, "UTF-8") ?></td>
                </tr>
            <?php endforeach; ?>
        </tbody>
    </table>

<?php endif; ?>

<?php require __DIR__ . "/footer.php"; ?>
