# Node.js: A Practical Course

This course focuses on **Node.js**: the JavaScript runtime used for command-line
programs, servers, automation, and other applications outside the browser. It
assumes you know basic JavaScript. If not, study `JavaScript-Course.md` first.

Node.js is not a different programming language. It runs JavaScript using the
V8 engine and supplies runtime APIs such as filesystem access, processes,
networking, streams, and cryptography. Browser APIs such as `document` and
`localStorage` are not normally available in Node.

The Node.js ecosystem is broad, so this course covers the runtime, its standard
library, common project practices, and a small HTTP application. Learn each
API further from current Node.js documentation when you use it.

## Learning path

1. Install Node and run JavaScript.
2. Use the command line, npm, and package scripts.
3. Understand modules, imports, and project structure.
4. Work with processes, environment variables, paths, and files.
5. Understand asynchronous Node APIs, errors, and the event loop.
6. Use events, buffers, and streams.
7. Build HTTP clients and servers.
8. Test, debug, secure, and profile Node applications.
9. Choose a deployment approach and build a capstone project.

## Setup and study workflow

Use a supported Node.js LTS release. Check the installed tools:

```sh
node --version
npm --version
```

Create a project:

```sh
mkdir node-learning
cd node-learning
npm init -y
```

For modern ES modules, set `"type": "module"` in `package.json`, or use the
`.mjs` extension. This course uses ES modules. Node also supports CommonJS,
which uses `require` and `module.exports`; learn the style a project already
uses and avoid mixing module systems casually.

Run a script:

```sh
node app.js
```

Type the examples yourself. Predict output before running them, and try both
valid and invalid inputs.

---

## Lesson 1: Node.js Runtime and Execution

Node.js runs JavaScript outside the browser. It is often used for:

- Command-line tools and scripts.
- HTTP APIs and web servers.
- Build tools and development servers.
- Automation and file processing.
- Network services and real-time applications.

Node combines the V8 JavaScript engine with Node APIs and a native event loop
and I/O implementation. Many I/O operations are asynchronous, so a program can
start work and handle its result later instead of blocking while it waits.

Node provides globals including `process`, `Buffer`, `console`, timers, and
`globalThis`. Many APIs are imported from built-in modules such as `node:fs`,
`node:path`, and `node:http`. Prefer the `node:` prefix for built-ins; it makes
their origin clear and avoids collisions with package names.

```js
console.log("Node version:", process.version);
console.log("Platform:", process.platform);
console.log("Current directory:", process.cwd());
console.log("Browser document exists:", typeof document !== "undefined");
```

`process.cwd()` is the process's current working directory. It is not
necessarily the directory containing the current source file.

**Exercise:** Print Node's version, platform, process ID, and working
directory. Explain which values might differ on another computer.

---

## Lesson 2: npm, package.json, and Dependencies

`package.json` describes a project: name, version, scripts, module settings,
and dependencies. Example:

```json
{
  "name": "node-learning",
  "private": true,
  "type": "module",
  "scripts": {
    "start": "node src/index.js",
    "test": "node --test"
  }
}
```

Common npm commands:

```sh
npm install
npm install package-name
npm install --save-dev test-tool
npm run
npm test
```

Dependencies required to run an application are usually `dependencies`;
development-only tools are usually `devDependencies`. `package-lock.json`
records a dependency tree so installs can be more reproducible. Commit it for
applications; follow the package's policy for libraries.

Install dependencies intentionally. Review package names and maintenance
before adding a package, keep dependencies updated, and avoid running
untrusted install scripts.

**Exercise:** Add a `start` script and run your program with `npm start`.

---

## Lesson 3: ES Modules and Project Structure

Node's ES modules support named and default exports:

```js
// src/math.js
export function add(first, second) {
  return first + second;
}

export const answer = 42;
```

```js
// src/index.js
import { add, answer } from "./math.js";

console.log(add(2, 3), answer);
```

Relative ESM imports include file extensions. A default export can be
imported with a locally chosen name:

```js
// src/greeting.js
export default function greet(name) {
  return `Hello, ${name}`;
}
```

```js
import greet from "./greeting.js";
```

A small application might use:

```text
node-learning/
  package.json
  package-lock.json
  src/
    index.js
    math.js
  test/
    math.test.js
```

Keep modules focused. Avoid importing a file that starts a server or performs
large side effects just to access one helper function. Separate reusable logic
from application startup.

### CommonJS

Older and some existing packages use CommonJS:

```js
const path = require("node:path");
module.exports = { value: 1 };
```

ES modules use `import`/`export`; CommonJS uses `require` and
`module.exports`. Package configuration and file extensions affect how Node
interprets files. For new projects, ES modules are a good default; for an
existing project, follow its established module system.

**Exercise:** Move a utility function into its own module and import it from
the app entry point. Add a second named export.

---

## Lesson 4: Process, Arguments, and Environment

The `process` object describes and controls the current Node process:

```js
console.log("Arguments:", process.argv);
console.log("Working directory:", process.cwd());
console.log("Environment mode:", process.env.NODE_ENV ?? "not set");
```

`process.argv` contains the executable path, script path, and command-line
arguments. Validate arguments rather than assuming they are present or valid.
`process.env` contains strings or missing values; it is not a typed config
store.

```js
const [operation, rawValue] = process.argv.slice(2);
const value = Number(rawValue);

if (operation !== "double" || !Number.isFinite(value)) {
  console.error("Usage: node app.js double <number>");
  process.exitCode = 1;
} else {
  console.log(value * 2);
}
```

Prefer setting `process.exitCode` and letting the event loop finish normally.
`process.exit()` terminates immediately and can interrupt pending output or
cleanup.

Environment variables are useful for runtime configuration, but should be
validated at startup:

```js
const port = Number(process.env.PORT ?? 3000);
if (!Number.isInteger(port) || port < 1 || port > 65535) {
  throw new Error("PORT must be a valid TCP port");
}
```

Do not commit passwords, tokens, private keys, or production secrets. Use the
hosting platform's secret manager or protected environment configuration.

**Exercise:** Build a CLI that accepts a filename, reports a useful usage
message when it is missing, and exits nonzero for invalid input.

---

## Lesson 5: Paths, URLs, and File System

Paths are platform-dependent. Use `node:path` rather than joining path strings
manually:

```js
import path from "node:path";
import { fileURLToPath } from "node:url";

const currentFile = fileURLToPath(import.meta.url);
const currentDirectory = path.dirname(currentFile);
const configPath = path.join(currentDirectory, "config.json");

console.log(configPath);
```

`process.cwd()` is based on where the command was launched. `import.meta.url`
identifies the current module. Pick the one that matches the desired path
semantics.

Use `node:fs/promises` for asynchronous filesystem operations:

```js
import { readFile, writeFile } from "node:fs/promises";

async function copyTextFile(source, destination) {
  const contents = await readFile(source, "utf8");
  await writeFile(destination, contents, "utf8");
}
```

File operations can fail. Handle expected errors and let unexpected errors
surface:

```js
import { readFile } from "node:fs/promises";

try {
  const text = await readFile("notes.txt", "utf8");
  console.log(text);
} catch (error) {
  if (error.code === "ENOENT") {
    console.error("The notes file does not exist.");
  } else {
    throw error;
  }
}
```

Do not use synchronous filesystem methods in request handlers or other
latency-sensitive paths unless blocking is intentional. Synchronous calls
block the JavaScript thread.

### URLs

Use the WHATWG `URL` API instead of manually splitting URL strings:

```js
const url = new URL("https://example.test/items?page=2");
console.log(url.hostname, url.pathname, url.searchParams.get("page"));
```

**Exercise:** Read a JSON file asynchronously, parse it with `JSON.parse`,
and report malformed JSON separately from a missing file.

---

## Lesson 6: Asynchronous Node.js and the Event Loop

Node programs can use synchronous code, callbacks, Promises, and `async` /
`await`. Most modern filesystem and network APIs provide Promise-based
interfaces. `await` can be used inside an `async` function or at the top level
of an ES module.

```js
import { readFile } from "node:fs/promises";

try {
  const text = await readFile("notes.txt", "utf8");
  console.log(text);
} catch (error) {
  console.error("Could not read notes:", error.message);
}
```

`async` functions always return Promises. Awaiting independent operations one
after another is slower than starting them together:

```js
const [first, second] = await Promise.all([
  readFile("first.txt", "utf8"),
  readFile("second.txt", "utf8"),
]);
```

`Promise.all` rejects if any input rejects. Use `Promise.allSettled` when all
outcomes must be collected. Always handle rejected operations at an appropriate
boundary.

Node's event loop allows JavaScript to coordinate non-blocking operations.
The exact scheduling involves phases and microtasks; do not rely on arbitrary
timing between independent timers, I/O, and Promise handlers. Avoid long,
CPU-heavy synchronous work on the main event-loop thread because it delays
other callbacks and requests.

### Cancellation and timeouts

Many APIs support `AbortSignal`. Use `AbortController` to request cancellation:

```js
const controller = new AbortController();
const timeout = setTimeout(() => controller.abort(), 2_000);

try {
  const response = await fetch("https://example.test/data", {
    signal: controller.signal,
  });
  console.log(response.status);
} finally {
  clearTimeout(timeout);
}
```

Cancellation is cooperative: the operation must support the signal. A timeout
does not automatically stop work that ignores it.

**Exercise:** Read two files concurrently and handle the case where one is
missing without losing information about the other result.

---

## Lesson 7: Events and EventEmitter

Node's `node:events` module provides `EventEmitter`, a common event pattern:

```js
import { EventEmitter } from "node:events";

const bus = new EventEmitter();

bus.on("lesson-complete", (lesson) => {
  console.log(`Completed: ${lesson}`);
});

bus.emit("lesson-complete", "Node modules");
```

`on` registers a listener; `once` registers a listener that runs once;
`off` removes a listener. An unhandled `'error'` event on an EventEmitter can
throw and terminate the process, so design error handling deliberately.

Event emitters are useful for in-process notifications, but are not a durable
message queue. They do not persist events or deliver them to other processes.

**Exercise:** Create a `Download` emitter that publishes progress and
completion events. Remove listeners when they are no longer needed.

---

## Lesson 8: Buffers, Streams, and Backpressure

`Buffer` represents bytes. It is used for files, sockets, and binary data:

```js
const bytes = Buffer.from("hello", "utf8");
console.log(bytes, bytes.toString("utf8"));
```

Do not assume arbitrary bytes are UTF-8 text. Encode/decode with the correct
format. Avoid creating huge buffers when a stream can process data in chunks.

Streams handle data incrementally:

- Readable: data can be consumed.
- Writable: data can be written.
- Duplex: readable and writable.
- Transform: modifies data while passing it through.

Use `pipeline` to connect streams and propagate errors:

```js
import { createReadStream, createWriteStream } from "node:fs";
import { pipeline } from "node:stream/promises";
import { createGzip } from "node:zlib";

await pipeline(
  createReadStream("large.log"),
  createGzip(),
  createWriteStream("large.log.gz"),
);
```

Backpressure is the signal that a writable destination cannot accept data as
quickly as a producer creates it. Respecting backpressure prevents memory
growth. `pipeline` handles stream flow and errors more safely than manually
connecting events.

**Exercise:** Build a command that counts lines from a large file using a
stream rather than reading the whole file into memory.

---

## Lesson 9: HTTP Clients with fetch

Modern Node versions provide a global `fetch`. It returns a Promise resolving
to a `Response`. HTTP error statuses such as 404 do not automatically reject
the Promise, so check `response.ok`.

```js
async function getJson(url) {
  const response = await fetch(url, {
    headers: { accept: "application/json" },
    signal: AbortSignal.timeout(5_000),
  });

  if (!response.ok) {
    throw new Error(`HTTP ${response.status}`);
  }

  return response.json();
}
```

For a POST request:

```js
async function postJson(url, payload) {
  const response = await fetch(url, {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify(payload),
  });

  if (!response.ok) throw new Error(`HTTP ${response.status}`);
  return response.json();
}
```

Production clients should consider timeouts, retries only where safe,
cancellation, response-size limits, authentication, rate limits, and logging
that does not expose secrets. Never blindly retry a non-idempotent request.

**Exercise:** Write a small client that requests a public JSON endpoint,
validates the status, and prints one selected field. Add timeout and error
handling.

---

## Lesson 10: Build an HTTP Server

Node includes `node:http`. This minimal server parses a URL and responds with
JSON:

```js
import { createServer } from "node:http";

const server = createServer((request, response) => {
  const url = new URL(request.url ?? "/", "http://localhost");

  if (request.method === "GET" && url.pathname === "/health") {
    response.writeHead(200, { "content-type": "application/json" });
    response.end(JSON.stringify({ status: "ok" }));
    return;
  }

  response.writeHead(404, { "content-type": "application/json" });
  response.end(JSON.stringify({ error: "Not found" }));
});

server.listen(3000, "127.0.0.1", () => {
  console.log("Listening on http://127.0.0.1:3000");
});
```

Use `127.0.0.1` for local-only development. Binding to `0.0.0.0` exposes the
server on available network interfaces; choose deliberately.

### Request bodies

Incoming request bodies are streams. Set a size limit and handle malformed
data before parsing JSON:

```js
async function readJsonBody(request, maxBytes = 1_000_000) {
  let size = 0;
  const chunks = [];

  for await (const chunk of request) {
    size += chunk.length;
    if (size > maxBytes) {
      throw new Error("Request body too large");
    }
    chunks.push(chunk);
  }

  const text = Buffer.concat(chunks).toString("utf8");
  return JSON.parse(text);
}
```

This helper illustrates the mechanics; a real server must map body-size,
content-type, and JSON errors to appropriate HTTP status codes and must validate
the parsed payload. Do not trust data because it is valid JSON.

### Server responsibilities

A useful API needs more than a listener:

- Route requests by method and path.
- Validate path parameters, query strings, headers, and body data.
- Return appropriate status codes and content types.
- Handle malformed requests and unexpected errors.
- Set timeouts and body-size limits.
- Log safely without writing credentials or personal data.
- Close gracefully when the process receives a termination signal.

For larger applications, a framework can help with routing and middleware.
Understand HTTP and Node's request/response model before relying on framework
magic.

**Exercise:** Add `GET /items` and `POST /items` routes using an in-memory
array. Validate input, return correct status codes, and test the endpoints.

---

## Lesson 11: Security for Node Applications

Security belongs in the design, not as a final patch:

- Validate all external input: CLI arguments, files, HTTP bodies, headers, and
  environment variables.
- Avoid `eval` and `new Function` with untrusted input.
- Use parameterized database queries; never concatenate user values into SQL.
- Keep secrets out of source control and logs.
- Set request size limits, timeouts, and rate limits on public services.
- Avoid path traversal when accepting filenames; constrain resolved paths to
  an allowed directory.
- Use secure transport (HTTPS) at an appropriate deployment boundary.
- Keep dependencies updated and audit unexpected packages and scripts.
- Avoid unsafe deserialization and do not assume JSON is trustworthy.
- Handle errors without exposing stack traces or secrets to remote clients.

Example path containment pattern (still validate the expected filename):

```js
import path from "node:path";

function resolveInside(directory, filename) {
  const root = path.resolve(directory);
  const target = path.resolve(root, filename);
  if (target !== root && !target.startsWith(root + path.sep)) {
    throw new Error("Path escapes the allowed directory");
  }
  return target;
}
```

Review platform-specific path behavior and symlink risks for security-sensitive
applications; string checks alone do not solve every filesystem threat.

---

## Lesson 12: Child Processes and Worker Threads

Use `node:child_process` to run external programs. Prefer argument arrays with
`spawn` or `execFile`; avoid passing untrusted input into a shell command:

```js
import { execFile } from "node:child_process";
import { promisify } from "node:util";

const execFileAsync = promisify(execFile);
const { stdout } = await execFileAsync("node", ["--version"]);
console.log(stdout.trim());
```

`exec` invokes a shell and is dangerous with unsanitized input. Child processes
have their own lifecycle, exit codes, stdout, stderr, and failure modes. Set
timeouts and resource limits where appropriate.

`worker_threads` can run JavaScript in parallel threads and are useful for
CPU-heavy work. They add communication and lifecycle complexity. For
CPU-intensive jobs, consider workers or processes; for I/O-bound work, async
APIs are often simpler. Measure before choosing.

**Exercise:** Run a safe built-in command with `execFile`, inspect its exit
code, and handle an executable that is not found.

---

## Lesson 13: Testing with the Node Test Runner

Node includes a test runner and assertions in the standard library:

```js
// src/math.js
export function add(first, second) {
  return first + second;
}
```

```js
// test/math.test.js
import test from "node:test";
import assert from "node:assert/strict";
import { add } from "../src/math.js";

test("add returns the sum", () => {
  assert.equal(add(2, 3), 5);
});
```

Run tests:

```sh
node --test
```

Test behavior, edge cases, invalid input, and errors. Keep tests repeatable:
avoid depending on the network, wall-clock timing, or external mutable state
unless the test deliberately covers that integration.

For HTTP server integration tests, listen on an ephemeral port and close the
server after testing. Use `try`/`finally` or test cleanup hooks to avoid
leaking handles.

**Exercise:** Test a CLI helper for valid input, missing input, and invalid
input. Add a test for a 404 server response.

---

## Lesson 14: Debugging, Logging, and Diagnostics

Use `console` for simple scripts. For applications, adopt structured logging
with levels and useful context. Do not log secrets, tokens, or sensitive
request bodies.

Debug with the Node inspector:

```sh
node --inspect app.js
```

For a process that should wait for a debugger:

```sh
node --inspect-brk app.js
```

Use an IDE or browser DevTools to attach, set breakpoints, inspect variables,
and step through code. Also learn:

- Stack traces and error causes.
- `node --trace-warnings` for warning origins.
- `node --cpu-prof` and `node --heap-prof` for profiling workflows.
- The `perf_hooks` module for performance measurements.
- Process monitoring and runtime metrics in production.

Measure representative workloads before optimizing. Profile first; do not
guess which code is slow.

---

## Lesson 15: Graceful Shutdown and Production Operation

Long-running programs need a lifecycle plan:

- Validate configuration at startup.
- Start listening only after required dependencies are ready.
- Handle termination signals by stopping new work and closing resources.
- Set timeouts so shutdown cannot wait forever.
- Report startup failures and set a nonzero process exit code.

Example outline:

```js
const shutdown = async (signal) => {
  console.log(`Received ${signal}; shutting down`);
  server.close((error) => {
    if (error) {
      console.error("Server close failed:", error);
      process.exitCode = 1;
    }
  });
};

process.once("SIGINT", () => shutdown("SIGINT"));
process.once("SIGTERM", () => shutdown("SIGTERM"));
```

This is only an outline. Real applications should also stop background jobs,
close database pools and message clients, prevent duplicate shutdown work, and
enforce a deadline.

Deployment may use a process manager, container, serverless runtime, or a
managed platform. Keep configuration outside source code, expose health checks,
send logs to the platform, and understand restart and shutdown behavior.

---

## Lesson 16: Node.js Topics to Explore Next

After the core runtime, choose topics based on the projects you want to build:

- Express, Fastify, or another HTTP framework.
- Databases, transactions, migrations, and connection pooling.
- WebSockets and real-time communication.
- Message queues and background jobs.
- Authentication, authorization, and session management.
- CLI parsing and terminal interfaces.
- TypeScript and build tooling.
- Native addons and the Node-API.
- Monitoring, tracing, and production incident response.
- Performance tuning, memory leaks, and load testing.

Frameworks and packages are not the Node.js runtime itself. Learn their
documentation and security model separately.

---

## Capstone: A Tested Node.js JSON API

Build a small API for study topics:

1. Use ES modules and a clear `src/` and `test/` structure.
2. Add `GET /health`, `GET /topics`, `GET /topics/:id`, and `POST /topics`.
3. Validate request method, URL, content type, size, and JSON data.
4. Return meaningful HTTP status codes and JSON responses.
5. Add unit tests for validation and integration tests for routes.
6. Read the port from a validated environment variable.
7. Add graceful shutdown and structured logging.
8. Document setup, run, test, and configuration commands.
9. Add persistence only after the in-memory API works and is tested.
10. Review path handling, secrets, dependencies, and error responses.

## Self-check

Before moving on, explain:

- What Node adds beyond the JavaScript language.
- The difference between ESM and CommonJS.
- Why `process.cwd()` and a module's directory may differ.
- Why synchronous I/O can harm a server.
- What Promises and the event loop do for I/O operations.
- Why streams and backpressure matter.
- Why `fetch` needs an `response.ok` check.
- Why a request body must be limited and validated.
- How to avoid shell injection with child processes.
- How a Node process should handle shutdown and testing.

This course provides a strong Node.js foundation, not every Node API or
third-party package. Use the official Node.js documentation for precise,
version-specific behavior and APIs.
