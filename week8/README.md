
# Week 8 - PHP Security and Authentication

## Week 8 Lesson 1

### Task 3: Attack Your Own Form Challenge

**1. Submit `"><script>alert(1)</script>` as the name. With escaping off, then on. Describe the difference.**

**Off:**

The browser executed the injected JavaScript and displayed an alert saying "1". This shows that the form was vulnerable to Cross-Site Scripting (XSS).

**On:**

The browser displayed the injected script as plain text instead of executing it. The `htmlspecialchars()` function escaped the HTML characters and prevented the JavaScript from running.

**2. In DevTools, delete the required attribute and submit empty. Does your PHP still reject it? It must.**

PHP rejected the empty submission and displayed the validation error.

Server-side validation still works even when the browser-side `required` attribute is removed.

**3. Change `<input type="number">` to `type="text"` in DevTools and submit abc as the score. Does PHP catch it?**

PHP rejected "abc" as the score.

Server-side validation using `is_numeric()` checks whether the submitted value is a valid number, even when the browser input type is changed.

---

## Week 8 Lesson 2

### Task 1: Generate and Verify a Hash Core

**1. Write `make-hash.php` that echoes `password_hash("student123", PASSWORD_DEFAULT)`. Reload it three times and note in a comment that the output differs every time, and why. Copy one hash into a `$users` array in `login.php`.**

The same password produces a different hash each time because `password_hash()` automatically generates a random salt.

This improves security because identical passwords do not produce identical stored hashes. The `password_verify()` function can still verify the password against its stored hash.

### Task 3: Prove the Protection is Real Challenge

**1. Remove `exit;` from `auth.php`, then run `curl -i http://localhost/week8/dashboard.php` while logged out. Does the protected HTML come back? Put the `exit;` back and run it again.**

**Without `exit;`:**

When I removed `exit;` from `auth.php` and ran the curl command, the response showed a redirect to `login.php`, but the dashboard HTML also appeared in the response.

**With `exit;` restored:**

After restoring `exit;` and running the curl command again, the response still returned a 302 redirect, but the dashboard HTML no longer appeared. The response had `Content-Length: 0`.

**2. In DevTools → Application, note the PHPSESSID value before and after logging in. Did it change, and why should it?**

**Before login:**

A different PHPSESSID value was assigned.

**After login:**

The PHPSESSID value changed after successful login.

The session ID changed because PHP regenerates the session ID after authentication. This helps prevent session fixation attacks.

**3. Delete the PHPSESSID cookie while on the dashboard and reload. What happens, and which line caused it?**

I deleted the PHPSESSID cookie while I was on the dashboard. After reloading the page, it redirected me back to `login.php` and created a new session ID.

Deleting the PHPSESSID cookie removes the browser's connection to the previous logged-in session. The `isset($_SESSION["user_id"])` check in `auth.php` detects that the user is no longer authenticated and redirects the user to `login.php`.
