Week 7 Lesson 1

Task 1: Prove the Server-Side Model Core

View Source shows the generated HTML and date, not the PHP code, because PHP executes on the server.

Task 3: Break It on Purpose — Three Ways Challenge

Challenge 1: Delete a semicolon.
(Note which line PHP blames versus where the mistake is.)

PHP Blames:
C:\Users\Asnea\techxp-activities-hands-on\week7\profile.php on line 16

Error Message:
Parse error: syntax error, unexpected token "echo" in C:\Users\Asnea\techxp-activities-hands-on\week7\profile.php on line 16

The Mistake Is:
$score = 90

Location of the Mistake:
C:\Users\Asnea\techxp-activities-hands-on\week7\profile.php on line 14

Challenge 2: Echo a variable you never set, with display_errors off, then on.

display_errors OFF:
Warning hidden from browser.

display_errors ON:
Warning: Undefined variable $name in C:\Users\Asnea\techxp-activities-hands-on\week7\profile.php on line 20

Explanation:
Turning off error display hides the warning but does not fix the undefined variable.

Challenge 3: Echo '<b>Hi</b>' raw, then wrapped in htmlspecialchars(). Describe what changed and why it matters for security.

Raw Output:
The browser interprets the HTML tag and displays bold text.

Escaped Output:
The browser displays the tag as literal text.

Explanation:
htmlspecialchars() converts special HTML characters into entities, preventing user-supplied text from being interpreted as HTML markup in this output context.