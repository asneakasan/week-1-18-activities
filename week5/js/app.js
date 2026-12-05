// TASK 1 - Wire it up and prove it runs

const name = "Asnea";

console.log(`Hello, ${name}! Welcome to JavaScript.`);

// SyntaxError: Unexpected end of input
// This error happens when a closing brace is missing.


// TASK 2 - A Grade Reporter

let score = 88;

const scoresToTest = [95, 88, 75, 74, 0];

for (const testScore of scoresToTest) {
    score = testScore;

    if (score >= 90) {
        console.log(`Score ${score}: Excellent`);
    } else if (score >= 75) {
        console.log(`Score ${score}: Passed`);
    } else {
        console.log(`Score ${score}: Needs improvement`);
    }

    console.log(`Passed: ${score >= 75}`);
}


// TASK 3 - Reproduce the Coercion Bug, Then Fix It

const qty = "5";
const price = 20;

console.log(qty + price);
// Output is "520" because + joins the string and number as text.

console.log(Number(qty) * price);
// Converts qty into a number, giving the correct total of 100.

console.log(qty == 5);
// true because == allows type conversion.

console.log(qty === 5);
// false because === checks both value and data type.

// Use === because it compares value and data type without automatic conversion.