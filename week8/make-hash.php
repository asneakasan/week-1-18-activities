
<?php
ini_set("display_errors", "1");
error_reporting(E_ALL);

// Generate a password hash using PASSWORD_DEFAULT.
echo password_hash("student123", PASSWORD_DEFAULT);

// The hash changes every time because password_hash()
// automatically generates a random salt for security.
?>
