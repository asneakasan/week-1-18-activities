<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($pageTitle ?? "My PHP Website") ?></title>
</head>
<body>
    <header>
        <h1>My PHP Website</h1>

        <nav>
            <a href="home.php">Home</a>
            <a href="about.php">About</a>
            <a href="class-list.php">Class List</a>
        </nav>
    </header>
    <hr>