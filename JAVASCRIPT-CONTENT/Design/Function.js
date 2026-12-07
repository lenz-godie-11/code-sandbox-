// JAVASCRIPT STUDY GUIDE
// Run the examples with: node Function.js
//
// Suggested order, from beginner to advanced:
// 1. Syntax: statements, expressions, comments, blocks, and semicolons.
// 2. Variables and types: let/const, primitives, objects, typeof, and dynamic
//    typing; undefined, null, NaN, truthy/falsy values, and type conversion.
// 3. Operators: arithmetic, assignment, comparison, strict equality, logical,
//    ternary, nullish coalescing, optional chaining, and operator precedence.
// 4. Control flow: if/else, switch, for/while/do loops, for...of, for...in,
//    break, continue, and choosing the right loop.
// 5. Built-in values: strings and template literals; Number, BigInt, Math,
//    Boolean, Date, and Intl.
// 6. Data structures: arrays and their methods; objects and properties;
//    destructuring, spread/rest, Map, Set, WeakMap, and WeakSet.
// 7. Functions: declarations, expressions, arrows, parameters, defaults,
//    rest parameters, return, callbacks, higher-order functions, and recursion.
// 8. Scope and function behavior: lexical scope, blocks, hoisting, closures,
//    `this`, and call/apply/bind.
// 9. Object model: prototypes, inheritance, classes, static/private members,
//    getters/setters, property descriptors, and object copying.
// 10. Language features: symbols, iterables, iterators, generators, and
//     regular expressions.
// 11. Reliability: errors, try/catch/finally, custom errors, strict mode,
//     debugging, and writing tests.
// 12. Data and organization: JSON, ES modules, imports, and exports.
// 13. Runtime concepts: execution contexts, the call stack, memory, and
//     garbage collection.
// 14. Practice: algorithms, edge cases, readable code, and refactoring.
//
// This file is a starting map, not an exhaustive reference for every API.
// Read the explanations in order, run the examples, then practice each topic.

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

// 9. `this` is determined by how a function is called. In a method call, it
// refers to the object before the dot. Arrow functions inherit `this` from
// their surrounding scope rather than creating their own.
const course = {
  title: "JavaScript",
  describe() {
    return `Studying ${this.title}`;
  },
};

console.log("Method and this:", course.describe());

// 10. Modern syntax helps work with data. Destructuring extracts values;
// rest gathers remaining values; spread copies or combines iterables/objects.
function showScores(first, ...remaining) {
  return [first, ...remaining];
}

const [firstScore, ...otherScores] = scores;
console.log("Destructuring and rest:", firstScore, otherScores);
console.log("Spread:", showScores(...scores));

// Optional chaining (`?.`) safely accesses a possibly missing property.
// Nullish coalescing (`??`) supplies a fallback only for null or undefined.
const contact = { profile: { nickname: "Ash" } };
console.log("Optional and nullish:", contact.profile?.nickname ?? "No nickname");

// 11. Map and Set are built-in collections. Map stores key-value pairs;
// Set stores unique values.
const lessonByDay = new Map([
  ["Monday", "values"],
  ["Tuesday", "functions"],
]);
const uniqueTopics = new Set(["arrays", "objects", "arrays"]);
console.log("Map and Set:", lessonByDay.get("Monday"), [...uniqueTopics]);

// 12. JavaScript objects use prototypes for shared behavior. Classes provide
// syntax for creating objects with a shared prototype.
class Animal {
  constructor(name) {
    this.name = name;
  }

  speak() {
    return `${this.name} makes a sound`;
  }
}

class Dog extends Animal {
  speak() {
    return `${this.name} barks`;
  }
}

const pet = new Dog("Rex");
console.log("Class and inheritance:", pet.speak());
console.log("Prototype:", Object.getPrototypeOf(pet) === Dog.prototype);

// 13. Iteration protocols let values work with `for...of`. Generators are a
// way to create iterators that produce values one at a time.
function* makeSteps() {
  yield "first";
  yield "second";
}

console.log("Generator:", [...makeSteps()]);

// 14. Regular expressions search and validate text. JSON converts supported
// data to and from a string; it does not preserve functions or undefined.
const hasDigits = /\d+/.test("lesson 3");
const learnerJson = JSON.stringify(learner);
console.log("Text and JSON:", hasDigits, JSON.parse(learnerJson).name);

// 15. Errors can be reported with `throw` and handled with `try...catch`.
try {
  throw new Error("Example error");
} catch (error) {
  console.log("Error handling:", error.message);
}

// 16. Modules divide programs into files. ES modules use `export` to expose
// values and `import` to use them elsewhere. Example syntax:
//   export const courseName = "JavaScript";
//   import { courseName } from "./course.js";
//
// Further topics to study: execution contexts, the call stack, lexical scope,
// hoisting, strict mode, property descriptors, symbols, memory, and garbage
// collection. These concepts help explain how JavaScript behaves internally.
