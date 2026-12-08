# JavaScript: A Practical Course

This course moves from the language basics to browser programming and Node.js.
Study the lessons in order, type the examples yourself, and complete the
exercises before moving on. The code blocks are examples, not one script: run
browser examples in an HTML page and Node.js examples with Node.

## What You Will Learn

By the end, you should be able to:

- Explain how JavaScript, the ECMAScript language, and its runtimes relate.
- Write programs with variables, types, operators, control flow, and functions.
- Work confidently with arrays, objects, collections, and built-in APIs.
- Understand scope, closures, `this`, prototypes, and classes.
- Handle errors and asynchronous work with Promises and `async`/`await`.
- Build browser interactions with the DOM and common Web APIs.
- Organize code into modules, test it, and use Node.js for command-line work.

## How to Study

1. Use a current browser or Node.js release.
2. Read one lesson, then type and change its examples.
3. Predict each example's output before running it.
4. Complete the exercises without copying the example verbatim.
5. Keep notes about errors and surprising behavior.
6. Build the projects at the end to combine topics.

For browser lessons, create an HTML file that loads your JavaScript with
`<script type="module" src="./main.js"></script>`. For Node lessons, save code
as `.mjs` or configure the project to use ES modules, then run `node file.mjs`.

---

## Lesson 1: JavaScript, ECMAScript, and Runtimes

JavaScript is the programming language. ECMAScript is the standard that
specifies the language. A JavaScript engine parses and executes code. Browsers
and Node.js embed engines and add their own APIs:

- The language includes values, functions, objects, classes, and Promises.
- Browsers add APIs such as the DOM, `fetch`, and `localStorage`.
- Node.js adds APIs such as filesystem access, processes, and server networking.

The same JavaScript language can run in different environments, but an API
available in one environment is not necessarily available in another. For
example, `document` is provided by browsers, not by ordinary Node.js programs.

### Scripts and modules

JavaScript can be run as a script or as a module. Modules have their own scope
and use `import` and `export`. Prefer modules for modern applications.

### Try it

```js
console.log("This JavaScript can run in Node.js or a browser.");
console.log("Runtime:", typeof process === "undefined" ? "browser-like" : "Node.js");
```

The environment check is only an illustration; real applications should
prefer explicit runtime boundaries over guessing the environment everywhere.

**Exercise:** Run the example in Node.js and in a browser console. Compare
which global APIs are available.

---

## Lesson 2: Syntax, Variables, and Values

JavaScript is case-sensitive. Statements are commonly written on separate
lines; semicolons are optional in many places, but consistent semicolon use
helps avoid automatic-semicolon-insertion surprises. Braces group blocks.
Use `//` for a line comment and `/* ... */` for a block comment.

Declare variables with:

- `const` when the binding will not be reassigned. This does **not** make an
  object or array immutable.
- `let` when the binding must be reassigned.
- `var` mainly when reading older code; its function scope and hoisting rules
  differ from `let` and `const`.

```js
const courseName = "JavaScript";
let lessonsCompleted = 0;
lessonsCompleted += 1;

const learner = { name: "Sam" };
learner.name = "Alex"; // The object can change even though learner is const.
```

### Primitive types

The primitive types are `string`, `number`, `bigint`, `boolean`, `undefined`,
`symbol`, and `null`. Objects are reference values; arrays and functions are
objects too.

```js
const title = "Types";                 // string
const score = 9.5;                     // number (includes integers)
const huge = 12345678901234567890n;    // bigint
const isReady = true;                  // boolean
let notSet;                            // undefined
const empty = null;                    // intentional absence
const uniqueKey = Symbol("key");       // unique symbol
const list = [1, 2, 3];                // array object

console.log(typeof title);             // "string"
console.log(typeof empty);             // "object" (historic JavaScript quirk)
console.log(Array.isArray(list));      // true
```

`typeof null === "object"` is a long-standing language quirk. Use
`Array.isArray(value)` to identify arrays. `NaN` is a number value that
represents an invalid numeric result; check it with `Number.isNaN(value)`.

### Primitive values versus object references

Primitives are copied as values. Objects are accessed through references:

```js
let first = 3;
let second = first;
second = 4;
console.log(first); // 3

const original = { count: 1 };
const alias = original;
alias.count = 2;
console.log(original.count); // 2: both variables refer to the same object
```

**Exercises**

1. Declare a person's name, age, and whether they are learning JavaScript.
2. Use `typeof` on each value, and use `Array.isArray` on an array.
3. Show the difference between reassigning a `let` variable and changing a
   property of a `const` object.

---

## Lesson 3: Operators, Equality, and Conversion

Operators combine or transform values:

```js
console.log(8 + 2);          // 10
console.log(8 / 2);          // 4
console.log(8 % 3);          // 2 (remainder)
console.log(2 ** 3);         // 8 (exponent)
console.log("Hello, " + "JS");
```

Use strict equality (`===`, `!==`) in ordinary application code. It compares
without converting one operand to the other's type:

```js
console.log(5 == "5");       // true: loose equality converts
console.log(5 === "5");      // false: different types
```

Other useful operators:

- Logical: `&&`, `||`, and `!`.
- Assignment: `=`, `+=`, `-=`, `??=`.
- Conditional: `condition ? valueA : valueB`.
- Nullish coalescing: `value ?? fallback` uses the fallback only for `null`
  or `undefined`.
- Optional chaining: `user.profile?.name` stops safely if a part is nullish.
- `typeof value` reports a type string; `instanceof` checks a prototype
  relationship.

Convert deliberately at input boundaries:

```js
const quantity = Number("12");
const label = String(12);
const enabled = Boolean(1);

console.log(quantity, label, enabled);
console.log(Number("not a number")); // NaN
console.log(Number.isNaN(Number("not a number"))); // true
```

Falsy values include `false`, `0`, `-0`, `0n`, `""`, `null`, `undefined`, and
`NaN`. Empty arrays and empty objects are truthy.

**Exercises:** Compare `==` and `===` with several pairs. Write a function
that returns `"adult"` or `"minor"` using a conditional expression. Try
`??` and `||` with `0` and an empty string; explain the difference.

---

## Lesson 4: Decisions and Loops

Use `if`/`else` for conditions and `switch` when comparing one expression
against several cases:

```js
const temperature = 18;

if (temperature > 25) {
  console.log("Warm");
} else if (temperature < 10) {
  console.log("Cold");
} else {
  console.log("Mild");
}

const role = "editor";
switch (role) {
  case "admin":
    console.log("Full access");
    break;
  case "editor":
    console.log("Can edit");
    break;
  default:
    console.log("Read-only");
}
```

Loops:

```js
for (let index = 0; index < 3; index += 1) {
  console.log(index);
}

let count = 0;
while (count < 2) {
  count += 1;
}

const colors = ["red", "green"];
for (const color of colors) {
  console.log(color); // values of an iterable
}

const settings = { theme: "dark", compact: true };
for (const key in settings) {
  console.log(key, settings[key]); // enumerable property keys
}
```

Use `for...of` for iterable values such as array items. `for...in` iterates
enumerable keys and is generally not the right way to loop over an array.
`break` exits a loop; `continue` skips to its next iteration. Avoid loops that
can never reach their exit condition.

**Exercise:** Print numbers 1 through 30. For multiples of three print
`Fizz`, for multiples of five print `Buzz`, and for both print `FizzBuzz`.

---

## Lesson 5: Strings, Numbers, and Regular Expressions

Strings are immutable sequences of text. Template literals use backticks for
interpolation and multiline strings:

```js
const firstName = "Ada";
const greeting = `Hello, ${firstName}!`;
console.log(greeting.toUpperCase());
console.log("  spaced  ".trim());
console.log("JavaScript".includes("Script"));
```

Other string methods include `slice`, `replace`, `split`, `startsWith`, and
`padStart`. They return new strings; they do not modify the original.

JavaScript's `number` type uses floating-point arithmetic:

```js
console.log(0.1 + 0.2);             // not exactly 0.3
console.log(Number.isFinite(10));   // true
console.log(Math.round(4.6));       // 5
console.log(Math.max(2, 8, 3));     // 8
```

Use integer minor units (such as cents) or a decimal arithmetic library for
financial calculations that require exact decimal behavior. Use `bigint` for
integers outside the safe `number` range; do not mix `bigint` and `number`
arithmetic without explicit conversion.

Regular expressions describe text patterns:

```js
const emailLike = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
console.log(emailLike.test("learner@example.com"));
console.log("room 42".match(/\d+/)?.[0]);
```

This pattern is only a basic format check, not a complete email validator.
Learn character classes, anchors, groups, quantifiers, flags, and escaping.

**Exercises:** Count words in a sentence. Extract all digit sequences from a
string. Format a number with `Intl.NumberFormat` for a chosen locale.

---

## Lesson 6: Arrays and Collection Methods

Arrays are ordered, zero-indexed collections. Common methods include
`push`/`pop`, `slice`, `includes`, `find`, `some`, `every`, `map`, `filter`,
and `reduce`.

```js
const prices = [5, 12, 8, 20];
const discounted = prices.map((price) => price * 0.9);
const expensive = prices.filter((price) => price >= 10);
const firstLarge = prices.find((price) => price > 10);
const total = prices.reduce((sum, price) => sum + price, 0);

console.log(discounted, expensive, firstLarge, total);
```

Some methods mutate the array (`push`, `sort`, `splice`); others return a
result (`map`, `filter`, `slice`). Know which behavior you need. `sort()`
converts values to strings by default; sort numbers with a comparator:

```js
const sorted = [10, 2, 30].toSorted((a, b) => a - b);
```

`toSorted` is available in modern runtimes. For older runtimes, copy first:
`[...values].sort((a, b) => a - b)`.

**Exercises:** Given an array of products, select those in stock, map them to
their names, and calculate the total price.

---

## Lesson 7: Objects, Destructuring, and Data Copying

Objects store properties. Property names are strings or symbols; values may
be any JavaScript value:

```js
const product = {
  name: "Notebook",
  price: 4.5,
  inStock: true,
  describe() {
    return `${this.name}: $${this.price}`;
  },
};

console.log(product.name);
console.log(product["inStock"]);
console.log(product.describe());
```

Use destructuring to read properties or array positions:

```js
const { name, price: unitPrice = 0 } = product;
const [firstItem, secondItem] = ["pen", "paper"];
```

Spread syntax copies the enumerable own properties into a new shallow object:

```js
const updatedProduct = { ...product, price: 5 };
```

A shallow copy still shares nested objects. Use `structuredClone(value)` for
many kinds of deep-copyable data, while understanding its supported types and
limitations. JSON round-tripping is not a general deep-copy solution.

Use `Object.keys`, `Object.values`, and `Object.entries` to inspect own
enumerable string-keyed properties. `Object.hasOwn(object, key)` checks for
an own property. The `in` operator also checks the prototype chain.

### Map, Set, and weak collections

- `Map` stores key-value entries and allows keys of any type.
- `Set` stores unique values.
- `WeakMap` and `WeakSet` hold weak references to object keys/values and are
  not enumerable; they are specialized tools, not default replacements.

**Exercise:** Model a shopping cart as an array of objects. Add an item,
update a quantity without mutating the original array, and calculate the
total.

---

## Lesson 8: Functions

Functions are reusable values. A function can receive parameters, return a
result, and be passed to another function.

```js
function area(width, height = width) {
  return width * height;
}

const square = function (side) {
  return area(side);
};

const double = (number) => number * 2;
console.log(area(3, 4), square(5), double(6));
```

Important forms and terms:

- **Declaration:** `function f() {}`; declarations are initialized differently
  from function expressions.
- **Expression:** `const f = function () {}`.
- **Arrow:** `const f = () => {}`; arrows do not have their own `this` or
  `arguments`, and cannot be called with `new`.
- **Default parameter:** `function f(value = 1) {}`; applies when omitted or
  passed as `undefined`, not when passed `null`.
- **Rest parameter:** `function f(...values) {}` gathers remaining arguments.
- **Callback:** a function passed to another function.
- **Higher-order function:** takes a function or returns one.
- **Pure function:** for the same inputs, returns the same output without
  changing external state.

Closures let a function retain access to variables from its lexical scope:

```js
function makeCounter() {
  let count = 0;
  return () => {
    count += 1;
    return count;
  };
}

const counter = makeCounter();
console.log(counter(), counter()); // 1, 2
```

**Exercises:** Write a `once(fn)` higher-order function that calls `fn` only
on its first invocation. Write a recursive function that sums positive
integers from 1 through `n`, and define its base case.

---

## Lesson 9: Scope, Hoisting, and `this`

Scope determines where a name can be accessed:

- Global scope: declared outside functions and blocks.
- Module scope: top-level names in an ES module.
- Function scope: names declared inside a function.
- Block scope: `let` and `const` inside `{ ... }`.

`let` and `const` are in a temporal dead zone from the start of their block
until their declaration is evaluated. `var` is function-scoped and can be
accessed before its declaration with the value `undefined`. Prefer `const`
and `let`, and declare variables near their use.

`this` is usually determined by the call site:

```js
const user = {
  name: "Mina",
  showName() {
    return this.name;
  },
};

console.log(user.showName()); // "Mina"
```

Passing `user.showName` alone loses the receiver in many contexts. Use
`bind`, or an arrow callback when lexical `this` is appropriate:

```js
const showUserName = user.showName.bind(user);
console.log(showUserName());

function Counter() {
  this.value = 0;
}
// `new Counter()` creates an instance and sets `this` to it.
```

`call` and `apply` invoke a function with a chosen `this`; `bind` returns a
new function with `this` (and optionally leading arguments) fixed.

Execution contexts and the call stack describe how function calls are
entered, tracked, and returned. Recursion consumes stack space; unbounded
recursion can cause a stack overflow.

---

## Lesson 10: Object-Oriented Programming, Prototypes, and Classes

Object-oriented programming (OOP) organizes code around objects that combine
state and behavior. JavaScript is prototype-based: an object can inherit from
another object. Classes are convenient syntax over this prototype system;
they do not change the underlying inheritance model.

### The four common OOP ideas

- **Encapsulation:** keep implementation details behind a small public API.
  JavaScript `#private` fields enforce private access; a leading underscore is
  only a convention.
- **Abstraction:** expose useful operations while hiding how they work. A
  method such as `withdraw` is a simpler interface than direct balance edits.
- **Inheritance:** reuse or specialize behavior through a prototype chain.
  Use `extends` for a true “is-a” relationship.
- **Polymorphism:** different objects provide the same operation, and caller
  code can use them through that shared behavior without checking each class.

### A class with encapsulation and validation

```js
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

const account = BankAccount.createEmpty("Kai");
account.deposit(50);
console.log(account.owner, account.balance);
```

`constructor` initializes each instance. Instance methods live on the class
prototype and are shared by instances. `static` methods belong to the class,
not an instance. A getter provides property-like access while keeping control
over what is exposed. Private fields cannot be read as `account.#balance`
outside the class body.

### Inheritance, overriding, and polymorphism

```js
class SavingsAccount extends BankAccount {
  constructor(owner, openingBalance, interestRate) {
    super(owner, openingBalance);
    this.interestRate = interestRate;
  }

  applyInterest() {
    this.deposit(this.balance * this.interestRate);
  }
}

class CheckingAccount extends BankAccount {
  withdraw(amount) {
    console.log("Checking account withdrawal");
    super.withdraw(amount);
  }
}

const accounts = [
  new SavingsAccount("Mina", 100, 0.02),
  new CheckingAccount("Ari", 80),
];

for (const item of accounts) {
  item.withdraw(10);
  console.log(item.owner, item.balance);
}
```

`extends` sets up prototype inheritance. A derived constructor must call
`super(...)` before using `this`. A subclass can override a method and use
`super.method(...)` to call the base implementation. The loop demonstrates
polymorphism: it calls the appropriate `withdraw` implementation on each
object.

Do not use inheritance only to share a few lines of code. It couples the
subclass to its base class and can make behavior difficult to change.

### Composition and object literals

Composition builds a larger behavior from smaller objects. It is often more
flexible than inheritance:

```js
const makeNotifier = (send) => ({
  notify(message) {
    send(`[notice] ${message}`);
  },
});

const consoleNotifier = makeNotifier((message) => console.log(message));
consoleNotifier.notify("Study composition");
```

Object literals are useful for simple records and behavior without needing a
class. Choose the simplest structure that clearly models the problem.

### Prototypes and property descriptors

Property lookup checks an object, then its prototype, continuing up the
prototype chain. `Object.getPrototypeOf(value)` inspects the direct prototype;
`Object.create(proto)` creates an object with a chosen prototype.
`Object.defineProperty` configures descriptor properties such as `writable`,
`enumerable`, and `configurable`. `Object.freeze` is shallow: nested objects
are not automatically frozen.

### OOP practice

1. Add a `transferTo(otherAccount, amount)` operation and ensure invalid
   transfers do not partially modify either account.
2. Create two payment methods with a common `pay(amount)` operation and write
   code that can use either one without checking its class.
3. Model a shopping cart by composing it with a pricing or discount object.
4. Explain when composition is clearer than `extends`.

---

## Lesson 11: Iteration, Symbols, and Generators

An iterable provides an iterator and can be consumed by `for...of`, spread,
or array destructuring. Arrays and strings are iterable. An iterator's
`next()` returns an object shaped like `{ value, done }`.

Generators use `function*` and `yield` to produce values lazily:

```js
function* ids() {
  yield "a";
  yield "b";
}

for (const id of ids()) {
  console.log(id);
}
```

Symbols are unique primitive values often used for non-string property keys
or well-known protocols such as `Symbol.iterator`. Avoid inventing custom
protocols until ordinary objects and functions are comfortable.

**Exercise:** Write a generator that yields the first `n` positive integers.

---

## Lesson 12: Errors and Defensive Programming

Throw an `Error` (or a suitable subclass) when an operation cannot complete.
Catch errors where you can recover, add useful context, or report a meaningful
message. Avoid empty catches that hide failures.

```js
function parseAge(text) {
  const age = Number(text);
  if (!Number.isInteger(age) || age < 0) {
    throw new TypeError("Age must be a non-negative integer");
  }
  return age;
}

try {
  console.log(parseAge("21"));
} catch (error) {
  console.error(error.name, error.message);
} finally {
  console.log("Validation finished");
}
```

`finally` runs whether an operation succeeds or throws. Custom errors can
extend `Error`, but include them when they make recovery or handling clearer.
Validate untrusted input at application boundaries; client-side validation
does not replace server-side validation.

---

## Lesson 13: Asynchronous JavaScript

JavaScript executes one piece of JavaScript at a time on a given thread.
Runtimes provide asynchronous APIs. The event loop coordinates the call stack
with queues of work. Promise reactions run as microtasks; timers are scheduled
through runtime APIs and run as tasks. Exact scheduling details vary by
runtime.

Callbacks are a basic async pattern, but deeply nested callbacks can be hard
to follow. Promises represent a future fulfillment or rejection:

```js
function delay(milliseconds) {
  return new Promise((resolve) => setTimeout(resolve, milliseconds));
}

delay(100)
  .then(() => "finished")
  .then((message) => console.log(message))
  .catch((error) => console.error("Failed:", error))
  .finally(() => console.log("Settled"));
```

Promise tools:

- `Promise.all`: fulfill when all fulfill; reject when one rejects.
- `Promise.allSettled`: wait for every result, fulfilled or rejected.
- `Promise.race`: settle with the first settled input.
- `Promise.any`: fulfill with the first fulfilled input; reject if all reject.
- `.then`, `.catch`, and `.finally`: chain and handle outcomes.

`async`/`await` is syntax built on Promises. Use `try`/`catch` around awaited
work when handling failure:

```js
async function loadTwoThings() {
  try {
    const results = await Promise.all([
      Promise.resolve("first"),
      Promise.resolve("second"),
    ]);
    return results;
  } catch (error) {
    console.error("Could not load data:", error);
    throw error; // Preserve failure for the caller.
  }
}
```

`Promise.all` is useful for independent work that can run concurrently.
Sequential `await` is appropriate when one result is needed before starting
the next operation. `AbortController` can signal cancellation to APIs that
support it. A timeout does not automatically cancel an operation unless the
API receives a cancellation signal.

**Exercises:** Create a Promise that resolves after a delay. Then make one
that rejects and handle it. Use `Promise.allSettled` to inspect mixed success
and failure results.

---

## Lesson 14: The DOM and Browser Events

The DOM (Document Object Model) is the browser's object representation of an
HTML document. It is a Web API, not a core part of ECMAScript.

Create `index.html`:

```html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>JavaScript DOM lesson</title>
  </head>
  <body>
    <main>
      <h1 id="heading">Study list</h1>
      <form id="topic-form">
        <label for="topic-input">New topic</label>
        <input id="topic-input" name="topic" required>
        <button>Add topic</button>
      </form>
      <ul id="topic-list"></ul>
    </main>
    <script type="module" src="./main.js"></script>
  </body>
</html>
```

Create `main.js`:

```js
const form = document.querySelector("#topic-form");
const input = document.querySelector("#topic-input");
const list = document.querySelector("#topic-list");

form.addEventListener("submit", (event) => {
  event.preventDefault();

  const topic = input.value.trim();
  if (!topic) return;

  const item = document.createElement("li");
  item.textContent = topic;
  list.append(item);
  form.reset();
  input.focus();
});
```

DOM concepts to learn:

- Find elements with `querySelector`/`querySelectorAll`.
- Read or update `textContent`, attributes, form values, and `classList`.
- Create and remove nodes with `createElement`, `append`, and `remove`.
- Register event handlers with `addEventListener`.
- Understand event objects, `target`, `currentTarget`, bubbling, capturing,
  delegation, and `preventDefault`.
- Use semantic HTML, labels, keyboard behavior, and accessible feedback.

Avoid putting untrusted strings into `innerHTML`; use `textContent` for plain
text. Unsafe HTML insertion can enable cross-site scripting (XSS).

**Exercise:** Add a remove button to each list item using event delegation.
Make the form show a helpful message when the topic is empty.

---

## Lesson 15: Browser APIs, Networking, and Storage

### Fetch and HTTP

`fetch` makes an HTTP request and returns a Promise. A response with status
404 or 500 still fulfills the fetch Promise, so check `response.ok`.

```js
async function loadTopics() {
  const response = await fetch("/api/topics");
  if (!response.ok) {
    throw new Error(`Request failed with status ${response.status}`);
  }
  return response.json();
}

loadTopics()
  .then((topics) => console.log(topics))
  .catch((error) => console.error("Could not load topics:", error));
```

Learn HTTP methods, headers, status codes, JSON request bodies, caching,
timeouts/cancellation with `AbortController`, and how CORS controls
cross-origin browser requests. CORS is not an authentication mechanism.

### Browser storage

- `localStorage` persists string key/value data for an origin.
- `sessionStorage` stores string key/value data for a browser tab session.
- Cookies are sent with HTTP requests according to their settings; secure
  authentication cookies need appropriate `Secure`, `HttpOnly`, and `SameSite`
  attributes, usually set by a server.

Storage example:

```js
const key = "study-progress";
localStorage.setItem(key, JSON.stringify({ completed: 3 }));

const savedText = localStorage.getItem(key);
const progress = savedText === null ? null : JSON.parse(savedText);
console.log(progress);
```

Handle malformed stored JSON in real applications. Do not store secrets or
sensitive authentication tokens in browser-accessible storage without
understanding the security risks.

Other browser APIs worth learning include URL/history, timers, clipboard,
geolocation and permissions, workers, canvas, and Web Components. Learn each
when a project needs it.

---

## Lesson 16: Modules, npm, and Node.js

ES modules use named or default exports:

```js
// math.js
export function add(a, b) {
  return a + b;
}
export const version = 1;
```

```js
// main.js
import { add, version } from "./math.js";
console.log(add(2, 3), version);
```

Use `package.json` to describe a Node project, its scripts, and dependencies.
Install dependencies intentionally and commit the lockfile. Modern Node.js
supports ES modules; CommonJS (`require`/`module.exports`) remains common in
older projects. Do not mix the two module systems without understanding the
project configuration.

Node.js provides APIs not available in a browser, such as filesystem and
process APIs:

```js
import { readFile } from "node:fs/promises";

async function readCourseFile() {
  const text = await readFile("./course.txt", "utf8");
  console.log(text);
}

readCourseFile().catch((error) => {
  console.error("Could not read course file:", error);
  process.exitCode = 1;
});
```

Learn command-line arguments, environment variables, paths, streams, HTTP
servers, and dependency management as separate Node.js topics. Never assume
browser globals such as `window` and `document` exist in Node.

---

## Lesson 17: JSON, Dates, Internationalization, and Advanced APIs

JSON is a text data format. `JSON.stringify` serializes supported values;
`JSON.parse` reads JSON text and throws on invalid JSON. JSON does not preserve
functions, symbols, `undefined`, or object identity.

`Date` represents an instant in time, but parsing and local time zones require
care. Use `Intl.DateTimeFormat` and `Intl.NumberFormat` for locale-sensitive
display:

```js
const now = new Date();
console.log(new Intl.DateTimeFormat("en", { dateStyle: "long" }).format(now));
console.log(new Intl.NumberFormat("en", { style: "currency", currency: "USD" })
  .format(12.5));
```

Advanced language/runtime topics include:

- `Proxy` and `Reflect` for intercepting object operations.
- `ArrayBuffer`, typed arrays, and `DataView` for binary data.
- Property descriptors and `Object.defineProperty`.
- `WeakRef` and `FinalizationRegistry` for specialized memory use cases; most
  application code should not need them.
- `WeakMap`/`WeakSet` for object-associated data without enumerable keys.

Do not reach for advanced features until ordinary objects, functions, and
collections solve the problem clearly.

---

## Lesson 18: Debugging, Testing, Security, and Performance

### Debugging and tests

Use browser developer tools or Node's inspector to set breakpoints, inspect
variables, and read stack traces. Log useful context while debugging, then
remove noisy logs before release.

Test behavior and edge cases, not implementation details. Node includes a
test runner and assertion library:

```js
// add.js
export function add(a, b) {
  return a + b;
}
```

```js
// add.test.js
import test from "node:test";
import assert from "node:assert/strict";
import { add } from "./add.js";

test("add returns the sum", () => {
  assert.equal(add(2, 3), 5);
});
```

Learn unit, integration, and end-to-end testing. Add cases for empty input,
invalid input, boundaries, and expected failures.

### Security basics

- Treat user input and network data as untrusted.
- Avoid `eval` and unsafe HTML construction.
- Validate on the server as well as in the browser.
- Do not put private keys, passwords, or server secrets in client-side code.
- Understand XSS, CSRF, same-origin policy, CORS, and secure cookie settings.
- Use dependencies intentionally and keep them updated.

### Performance and maintainability

Write clear code first. Measure before optimizing. Learn algorithmic
complexity, avoid unnecessary repeated work, and understand memory references.
Use linting and formatting tools consistently. Prefer small functions, clear
names, and modules with focused responsibilities.

---

## Suggested Projects

Build these in order, adding tests and a README for each:

1. **Command-line quiz:** arrays, objects, functions, loops, validation.
2. **Expense tracker:** object modeling, dates, formatting, storage, tests.
3. **Browser study list:** DOM, forms, events, accessible interactions.
4. **API dashboard:** fetch, Promises, async/await, loading and error states.
5. **Node command-line tool:** modules, arguments, filesystem, error handling.
6. **Final project:** combine a browser interface with a Node API, persistence,
   tests, and documented setup.

## Self-Check

Before moving on, try to explain without looking up the answer:

- Why can a `const` object's properties change?
- What is the difference between `==` and `===`?
- What is a closure, and when is it useful?
- How does `this` differ in a method and an arrow function?
- How are prototypes related to classes?
- What happens when a Promise fulfills or rejects?
- Why should `fetch` code check `response.ok`?
- Why is `textContent` safer than inserting untrusted text with `innerHTML`?
- Which APIs belong to browsers, and which belong to Node.js?
- How do you test an error path as well as a successful path?

This course covers the central JavaScript language and common browser/Node.js
workflows. The ecosystem is large and changes over time, so use current
official documentation when studying a specific API.
