// JAVASCRIPT STUDY GUIDE
// Run the examples with: node Function.js
//
// Suggested order, from beginner to advanced:
// 1. JavaScript and runtimes: ECMAScript, engines, scripts, modules, browsers,
//    and Node.js; learn which features belong to the language or the runtime.
// 2. Syntax and values: statements, expressions, variables, primitives,
//    objects, typeof, undefined, null, NaN, truthiness, and type conversion.
// 3. Operators and flow: arithmetic, comparison, strict equality, logical and
//    ternary operators; if/else, switch, loops, break, and continue.
// 4. Built-in data: strings, numbers, BigInt, Math, Date, Intl, arrays,
//    objects, destructuring, spread/rest, Map, Set, WeakMap, and WeakSet.
// 5. Functions: declarations, expressions, arrows, parameters, callbacks,
//    higher-order functions, recursion, scope, hoisting, closures, and `this`.
// 6. Object model: prototypes, classes, inheritance, private/static fields,
//    getters/setters, property descriptors, and object composition.
// 7. Advanced language features: symbols, iterables, iterators, generators,
//    regular expressions, JSON, and modules.
// 8. Errors and quality: exceptions, debugging, tests, performance, security,
//    readable code, and refactoring.
// 9. Asynchronous JavaScript: callbacks, the event loop, tasks, Promises,
//    async/await, and handling failures.
// 10. Browser JavaScript: DOM, events, forms, fetch/networking, storage, and
//     browser APIs. The DOM is a browser API, not part of ECMAScript itself.
// 11. Node.js: modules, npm, process, environment variables, and file APIs.
// 12. Runtime internals: execution contexts, call stack, memory, and garbage
//     collection. Practice each topic with small projects and edge cases.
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

// 12. Object-oriented programming groups state and behavior. JavaScript
// classes use prototypes for shared behavior.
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

// Encapsulation: private fields can only be accessed inside the class.
// A public method controls how that state changes.
class BankAccount {
  #balance;

  constructor(owner, openingBalance = 0) {
    if (openingBalance < 0) {
      throw new RangeError("Opening balance cannot be negative");
    }

    this.owner = owner;
    this.#balance = openingBalance;
  }

  get balance() {
    return this.#balance;
  }

  deposit(amount) {
    if (!Number.isFinite(amount) || amount <= 0) {
      throw new RangeError("Deposit must be a positive finite number");
    }

    this.#balance += amount;
  }

  withdraw(amount) {
    if (!Number.isFinite(amount) || amount <= 0 || amount > this.#balance) {
      throw new RangeError("Invalid withdrawal");
    }

    this.#balance -= amount;
  }

  static createEmpty(owner) {
    return new BankAccount(owner);
  }
}

class SavingsAccount extends BankAccount {
  constructor(owner, openingBalance, interestRate) {
    super(owner, openingBalance);
    this.interestRate = interestRate;
  }

  applyInterest() {
    this.deposit(this.balance * this.interestRate);
  }
}

const savingsAccount = new SavingsAccount("Mina", 100, 0.02);
savingsAccount.applyInterest();
savingsAccount.withdraw(10);
console.log("OOP encapsulation and inheritance:", savingsAccount.balance);

// Polymorphism: each object can implement the same operation differently.
const speakers = [new Animal("Bird"), new Dog("Rex")];
console.log("OOP polymorphism:", speakers.map((animal) => animal.speak()));

// Composition: a cart uses a separate pricing behavior instead of inheriting
// from a pricing class.
const pricing = {
  total(items) {
    return items.reduce((sum, item) => sum + item.price, 0);
  },
};

const shoppingCart = {
  items: [{ price: 4 }, { price: 6 }],
  pricing,
  total() {
    return this.pricing.total(this.items);
  },
};

console.log("OOP composition:", shoppingCart.total());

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

// 16. Asynchronous work completes later. A Promise represents its eventual
// result; `.then`, `.catch`, and `.finally` attach handlers to that result.
function getLessonData() {
  return Promise.resolve({ title: "Asynchronous JavaScript" });
}

getLessonData()
  .then((data) => console.log("Promise:", data.title))
  .catch((error) => console.error("Promise error:", error))
  .finally(() => console.log("Promise settled"));

// `async` functions always return a Promise. `await` pauses that function
// until a Promise settles; use try/catch to handle a rejected Promise.
async function showLessonTitle() {
  try {
    const data = await getLessonData();
    console.log("async/await:", data.title);
  } catch (error) {
    console.error("Async error:", error);
  }
}

showLessonTitle();

// Promise.all waits for all inputs; Promise.race settles with the first one.
Promise.all([Promise.resolve("one"), Promise.resolve("two")]).then((results) => {
  console.log("Promise.all:", results);
});

// JavaScript runs synchronous code first. Promise handlers run as microtasks;
// timers such as setTimeout run later as tasks (also called macrotasks).
console.log("Event loop: synchronous start");
setTimeout(() => console.log("Event loop: timer task"), 0);
Promise.resolve().then(() => console.log("Event loop: Promise microtask"));
console.log("Event loop: synchronous end");

// 17. Browser DOM: the Document Object Model represents the page as a tree
// of nodes. Select elements, read/update text and classes, create elements,
// and listen for events. This guarded example is safe to run under Node.js.
if (typeof document !== "undefined") {
  const demo = document.querySelector("#js-study-demo");

  if (demo) {
    const button = document.createElement("button");
    button.textContent = "Click to study";
    button.addEventListener("click", () => {
      button.textContent = "Keep practicing!";
    });
    demo.append(button);
  }
}

// DOM topics to practice in an HTML page:
// - querySelector/querySelectorAll, textContent, attributes, and classList
// - createElement, append, remove, and traversing parent/child elements
// - addEventListener, event.target/currentTarget, bubbling, and delegation
// - forms, input validation, preventDefault, and accessible interactions
// Prefer textContent for plain text. Setting untrusted text with innerHTML can
// create cross-site scripting (XSS) vulnerabilities.

// Browser APIs extend JavaScript. For example, fetch() makes HTTP requests;
// responses must be checked because HTTP errors do not always reject fetch.
// Example for browser code (requires an available /api/lessons endpoint):
//   fetch("/api/lessons")
//     .then((response) => {
//       if (!response.ok) throw new Error(`HTTP ${response.status}`);
//       return response.json();
//     })
//     .then((data) => console.log(data))
//     .catch((error) => console.error(error));
//
// Other browser topics: localStorage/sessionStorage, cookies, URL, timers,
// history, workers, canvas, permissions, and the same-origin/CORS model.

// 18. Modules divide programs into files. ES modules use `export` to expose
// values and `import` to use them elsewhere. Example syntax:
//   export const courseName = "JavaScript";
//   import { courseName } from "./course.js";
//
// Node.js topics include npm/package.json, process and environment variables,
// built-in modules, and file access (for example node:fs). Browser and Node
// environments provide different APIs even though both run JavaScript.
//
// Further topics to study: execution contexts, the call stack, lexical scope,
// hoisting, strict mode, property descriptors, symbols, memory, and garbage
// collection. These concepts help explain how JavaScript behaves internally.
