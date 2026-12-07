// JavaScript function fundamentals
// Run this file with: node Function.js

// JavaScript is a programming language used in browsers, servers (for example,
// Node.js), and many other environments. A JavaScript engine runs the code.
// The examples below are standard JavaScript and can be run with Node.js.

// 1. Variables store values. Prefer `const`; use `let` when reassignment is
// needed. `var` is an older form with different scoping rules.
const learnerName = "Ashura";
let completedLessons = 1;
completedLessons += 1;
console.log("Variables:", learnerName, completedLessons);

// 2. JavaScript has primitive values such as strings, numbers, booleans,
// undefined, null, bigint, and symbols. Arrays, objects, and functions are
// objects. `typeof null` is a historical quirk and returns "object".
const lessonTitle = "JavaScript";
const lessonCount = 10;
const isBeginner = true;
let notAssigned;
const noValue = null;
const topics = ["values", "objects", "functions"];
const learner = { name: learnerName, lessons: completedLessons };

console.log("Types:", typeof lessonTitle, typeof lessonCount, typeof isBeginner);
console.log("Missing values:", notAssigned, noValue, typeof noValue);
console.log("Array and object:", topics, learner.name);

// 3. Operators do arithmetic, join strings, and compare values. Use `===`
// and `!==` for strict comparisons to avoid implicit type conversion.
console.log("Arithmetic:", 7 + 3, 7 * 3, 7 % 3);
console.log("Strict comparison:", 5 === 5, "5" === 5);
console.log("Logical operators:", isBeginner && completedLessons > 0);

// Convert values explicitly when needed.
console.log("Conversion:", Number("42"), String(42), Boolean(1));

// 4. Branches let a program choose what to do.
if (completedLessons >= 2) {
  console.log("Condition:", "Ready for the next topic");
} else {
  console.log("Condition:", "Keep practicing");
}

// 5. Loops repeat work. `for...of` is useful for array values.
for (const topic of topics) {
  console.log("Topic:", topic);
}

// 6. Arrays hold ordered values and provide methods for common operations.
const scores = [80, 95, 70];
const doubledScores = scores.map((score) => score * 2);
const passingScores = scores.filter((score) => score >= 75);
const totalScore = scores.reduce((total, score) => total + score, 0);

console.log("Array methods:", doubledScores, passingScores, totalScore);

// 7. Objects group related data as key-value properties. Destructuring reads
// properties into variables, and spread creates a shallow copy with changes.
const { name: savedName, lessons } = learner;
const updatedLearner = { ...learner, lessons: lessons + 1 };
console.log("Objects:", savedName, updatedLearner);

// 8. Functions package reusable behavior. They can accept inputs, return
// outputs, and be passed to other functions (as in `map` and `filter` below).

// 1. A function declaration can be called by its name.
function getName(name) {
  return name;
}

console.log("Declaration:", getName("Ashura"));

// 2. Parameters pass values into a function. A default is used when omitted.
function greet(name = "friend") {
  return `Hello, ${name}!`;
}

console.log("Default parameter:", greet());
console.log("Argument:", greet("JavaScript learner"));

// 3. `return` sends a result back to the caller.
function add(firstNumber, secondNumber) {
  return firstNumber + secondNumber;
}

console.log("Return value:", add(2, 3));

// 4. A function expression is stored in a variable.
const multiply = function (firstNumber, secondNumber) {
  return firstNumber * secondNumber;
};

console.log("Function expression:", multiply(4, 3));

// 5. Arrow functions are a shorter syntax, often used for small callbacks.
const double = (number) => number * 2;
const numbers = [1, 2, 3];

console.log("Arrow function:", double(5));
console.log("Callback with map:", numbers.map(double));

// 6. A function can use variables from the scope where it was created.
function makeCounter() {
  let count = 0;

  return function () {
    count += 1;
    return count;
  };
}

const nextCount = makeCounter();
console.log("Closure:", nextCount(), nextCount());

// 9. Errors can be reported with `throw` and handled with `try...catch`.
try {
  throw new Error("Example error");
} catch (error) {
  console.log("Error handling:", error.message);
}

// 10. Promises represent work that may finish later. `async` functions return
// promises, and `await` reads their result. This runs in Node.js and browsers.
async function loadLesson() {
  const result = await Promise.resolve("Async lesson loaded");
  return result;
}

loadLesson().then((result) => console.log("Asynchronous code:", result));

// In a browser, JavaScript can also work with the page through the DOM,
// respond to events such as clicks, and use browser APIs like fetch().
// Node.js does not provide a page DOM by default.
//
// Larger projects split code into modules. ES modules use `export` to expose
// values and `import` to use them in another file.
