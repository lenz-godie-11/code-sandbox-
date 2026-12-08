# Python: A Practical Course

This course is a structured path from Python basics to building, testing, and
maintaining real programs. Examples target Python 3.11 or newer. Work through
the lessons in order, type the examples yourself, and complete the exercises.
The Python ecosystem is very large, so this course covers the language and
common workflows rather than every third-party library.

## What You Will Learn

- Write Python programs using clear syntax, variables, and built-in types.
- Work with collections, functions, modules, files, and exceptions.
- Understand Python's object model, iterators, generators, and decorators.
- Add type hints, tests, and useful error handling.
- Use virtual environments and install project dependencies safely.
- Choose appropriate tools for command-line, asynchronous, and concurrent work.

## How to Study

1. Use Python 3.11 or newer and confirm the interpreter with `python --version`.
2. Read a lesson and type each example instead of copying it blindly.
3. Predict the output before running the code.
4. Do the exercises and deliberately test invalid and boundary inputs.
5. Build the projects at the end and keep each project in its own folder.

Python is an interpreted, dynamically typed, general-purpose language. The
reference implementation most people use is CPython, but other implementations
exist. Python is commonly used for automation, web services, data analysis,
scientific computing, scripting, and education.

---

## Lesson 1: Install, Run, and Organize Python

Check your Python version:

```sh
python --version
```

On some systems, use `python3` instead of `python`. Run a script with:

```sh
python hello.py
```

Python also has an interactive prompt (REPL). Start it with `python`, enter
expressions, and leave with `exit()`.

Create a project and an isolated virtual environment:

```sh
mkdir hello-python
cd hello-python
python -m venv .venv
```

Activate it:

```sh
# macOS/Linux
source .venv/bin/activate

# Windows PowerShell
.venv\Scripts\Activate.ps1
```

Use `python -m pip install package-name` to install a dependency into the
active environment. Deactivate the environment with `deactivate`. Avoid
installing project dependencies globally.

**Exercise:** Create `hello.py`, print a greeting, and run it from a terminal.

---

## Lesson 2: Syntax, Names, and Basic Values

Indentation defines blocks in Python. Use four spaces per indentation level
and keep indentation consistent. A colon introduces a block:

```python
if True:
    print("This line is inside the block")
```

Names are case-sensitive. Use `snake_case` for variables and functions, and
`PascalCase` for classes. Comments start with `#`.

```python
# A name refers to an object.
course_name = "Python"
lesson_count = 1
is_beginner = True
not_assigned = None

print(course_name, lesson_count, is_beginner, not_assigned)
```

The basic built-in types include:

- `int`: integers of arbitrary precision.
- `float`: floating-point numbers.
- `complex`: complex numbers.
- `bool`: `True` or `False` (a subtype of `int`).
- `str`: immutable Unicode text.
- `NoneType`: the type of the single value `None`.

Collections and other values have their own types, including `list`, `tuple`,
`dict`, `set`, `range`, and functions.

Use `type(value)` to inspect a value's exact type, and `isinstance(value, T)`
to check whether it is an instance of a type or subclass:

```python
value = 42
print(type(value))
print(isinstance(value, int))
```

Python is dynamically typed: names can be rebound to objects of different
types. Type hints can help tools and readers, but Python does not enforce most
annotations at runtime.

**Exercises:** Store a name, age, and favorite language in variables. Print
their types. What type is `True`? What does `type(None)` return?

---

## Lesson 3: Numbers, Strings, Conversion, and Input

Arithmetic operators include `+`, `-`, `*`, `/`, `//` (floor division), `%`
(remainder), and `**` (power):

```python
print(7 + 2)   # 9
print(7 / 2)   # 3.5
print(7 // 2)  # 3
print(7 % 2)   # 1
print(2 ** 3)  # 8
```

Strings can use single or double quotes. Triple quotes are useful for
multiline strings and docstrings. Strings are immutable:

```python
first_name = "Ada"
greeting = f"Hello, {first_name}!"
print(greeting.upper())
print("  text  ".strip())
print("one,two".split(","))
```

An f-string evaluates expressions inside `{}`. Use `str.format` or other
formatting approaches when appropriate, but f-strings are usually the clearest
choice for simple interpolation.

`input()` always returns a string. Convert it explicitly:

```python
age_text = input("How old are you? ")
age = int(age_text)
print(f"Next year you will be {age + 1}.")
```

Conversions include `int("12")`, `float("2.5")`, `str(12)`, and `bool(value)`.
Invalid conversions raise exceptions. `bool(value)` is `False` for values
such as `0`, `""`, `[]`, `{}`, `set()`, and `None`; most other values are
truthy.

Floating-point values approximate many decimal fractions:

```python
print(0.1 + 0.2)  # May display 0.30000000000000004
```

For exact decimal arithmetic such as money, learn the `decimal.Decimal` type
and construct decimals from strings (for example `Decimal("0.10")`).

**Exercises:** Ask for two numbers, convert them, and print their sum and
product. Ask for a person's name and print a personalized greeting.

---

## Lesson 4: Comparisons, Boolean Logic, and Decisions

Comparison operators include `==`, `!=`, `<`, `<=`, `>`, and `>=`. Use `==`
to compare values. Use `is` to test object identity, commonly to check for
`None`:

```python
value = None
if value is None:
    print("No value was provided")
```

Boolean operators are `and`, `or`, and `not`. They short-circuit and return
one of their operands, not necessarily a `bool`.

```python
age = 20
has_id = True

if age >= 18 and has_id:
    print("Entry allowed")
elif age >= 18:
    print("Please show identification")
else:
    print("Not old enough")
```

Use `match` when several patterns make the code clearer (Python 3.10+):

```python
command = "start"

match command:
    case "start":
        print("Starting")
    case "stop":
        print("Stopping")
    case _:
        print("Unknown command")
```

Do not use `is` as a replacement for `==` on numbers or strings. Identity
checks whether two names refer to the same object; equality checks whether
their values compare equal.

**Exercise:** Write a grade classifier with `if`/`elif`/`else`, including
input validation for a score from 0 to 100.

---

## Lesson 5: Loops and Iteration

`for` loops iterate over items. A `while` loop repeats while its condition is
true:

```python
for number in range(3):
    print(number)  # 0, 1, 2

count = 0
while count < 3:
    count += 1
```

`range(stop)` ends before `stop`. It also accepts a start and step:
`range(start, stop, step)`.

Use `break` to exit a loop and `continue` to skip to the next iteration.
`enumerate` provides an index and value; `zip` iterates over sequences
together:

```python
names = ["Mina", "Kai"]
for index, name in enumerate(names, start=1):
    print(index, name)

for name, score in zip(names, [90, 85]):
    print(name, score)
```

A loop's `else` block runs if the loop ends normally (without `break`). It is
valid but can be surprising; use it only when it makes the intent clearer.

**Exercise:** Print a multiplication table. Add a search that stops on the
first matching item and reports whether a match was found.

---

## Lesson 6: Lists, Tuples, Dictionaries, and Sets

### Lists

Lists are ordered and mutable:

```python
tasks = ["read", "practice"]
tasks.append("review")
tasks[0] = "study"
print(tasks[0], tasks[-1], tasks[1:3])
```

Indexing starts at zero; negative indexes count from the end. Slices use
`start:stop:step` and exclude the stop position.

### Tuples

Tuples are ordered and immutable:

```python
point = (3, 5)
x, y = point
```

Use a one-item tuple with a trailing comma: `(value,)`.

### Dictionaries

Dictionaries map hashable keys to values:

```python
person = {"name": "Ari", "age": 31}
person["city"] = "Oslo"
print(person["name"])
print(person.get("country", "Unknown"))

for key, value in person.items():
    print(key, value)
```

Use `dict.get` when a missing key should have a default. Direct indexing
(`person["missing"]`) raises `KeyError`.

### Sets

Sets contain unique hashable values and are useful for membership and
set operations:

```python
languages = {"Python", "JavaScript", "Python"}
print(languages)  # One "Python" entry

backend = {"Python", "Go"}
frontend = {"JavaScript", "TypeScript"}
print(backend | frontend)  # union
```

Sets are not sequences: do not rely on a meaningful positional order.

### Mutability and copying

Lists and dictionaries are mutable. Assignment makes another name for the
same object:

```python
original = [1, 2]
alias = original
alias.append(3)
print(original)  # [1, 2, 3]
```

Use `original.copy()` or `list(original)` for a shallow copy. Nested mutable
objects remain shared. Learn `copy.deepcopy` only when a deep copy is actually
needed.

**Exercise:** Build a contact book dictionary. Add, update, find, and remove
contacts; handle a missing contact without crashing.

---

## Lesson 7: Comprehensions and Unpacking

Comprehensions create collections from iterables:

```python
squares = [number * number for number in range(6)]
even_squares = [number * number for number in range(6) if number % 2 == 0]
lookup = {number: number * number for number in range(4)}
unique_lengths = {len(word) for word in ["cat", "bird", "fox"]}
```

Use a comprehension when it remains easy to read. A regular loop is clearer
for complex transformations or side effects.

Unpacking assigns items to multiple names:

```python
first, second = ("a", "b")
head, *middle, tail = [1, 2, 3, 4]
```

The `*` operator can unpack an iterable into function arguments or a new
list. The `**` operator can unpack a mapping into keyword arguments or a new
dictionary.

**Exercise:** Given a list of words, create a dictionary mapping each word
to its length, excluding words shorter than four characters.

---

## Lesson 8: Functions

Define a function with `def`. Parameters name inputs; `return` sends a result
back to the caller. A function without a `return` statement returns `None`.

```python
def rectangle_area(width: float, height: float = 1.0) -> float:
    """Return the area of a rectangle."""
    return width * height


print(rectangle_area(4, 3))
print(rectangle_area(5))
```

### Parameters and arguments

- Positional arguments match parameters by position.
- Keyword arguments name a parameter: `rectangle_area(width=4, height=3)`.
- Default values apply when an argument is omitted.
- `*args` gathers extra positional arguments into a tuple.
- `**kwargs` gathers extra keyword arguments into a dictionary.
- `/` and `*` in a signature can make parameters positional-only or
  keyword-only.

```python
def report(title, /, *values, loud=False, **metadata):
    print(title, values, loud, metadata)


report("scores", 10, 20, loud=True, unit="points")
```

Avoid mutable default arguments. Defaults are evaluated once when the
function is defined:

```python
def add_item(item, items=None):
    if items is None:
        items = []
    items.append(item)
    return items
```

### Scope, lambdas, and closures

Names are resolved using Python's local, enclosing, global, and built-in
scope rules (LEGB). A function can read a name from an enclosing scope. Use
`nonlocal` to rebind an enclosing function variable and `global` only when
access to a module-level binding is needed; redesigning to pass data explicitly
is often clearer.

```python
def make_counter():
    count = 0

    def next_value():
        nonlocal count
        count += 1
        return count

    return next_value
```

A `lambda` is a small anonymous function expression. Use `def` for logic
that needs statements, a docstring, or a descriptive name.

**Exercises:** Write a function that returns the largest of three values.
Write a function that accepts any number of numbers and returns their average,
including a clear behavior for no inputs.

---

## Lesson 9: Modules, Packages, and the Import System

A module is a `.py` file. Import names from it:

```python
import math
from pathlib import Path

print(math.sqrt(81))
print(Path("notes.txt").suffix)
```

Prefer explicit imports and avoid `from module import *`. Python searches
`sys.path` for modules; a file in the current folder can shadow a standard
library or installed module if it has the same name (for example, avoid naming
a project file `json.py`).

A package groups modules in a directory. Modern Python supports namespace
packages without `__init__.py`; regular packages commonly include it:

```text
my_project/
    pyproject.toml
    src/
        my_project/
            __init__.py
            calculations.py
    tests/
```

Use an entry-point guard so a module can be imported without running its
command-line behavior:

```python
def main():
    print("Program started")


if __name__ == "__main__":
    main()
```

**Exercise:** Create a package with one module containing two math functions
and another module that imports and uses them.

---

## Lesson 10: Exceptions and Error Handling

An exception represents an error or another exceptional condition.
`try`/`except` handles errors you can meaningfully recover from:

```python
def parse_quantity(text: str) -> int:
    try:
        quantity = int(text)
    except ValueError as error:
        raise ValueError("Quantity must be a whole number") from error

    if quantity < 0:
        raise ValueError("Quantity cannot be negative")
    return quantity
```

Catch specific exception types. Avoid bare `except:` and avoid swallowing an
exception silently. `else` runs when the `try` block succeeds; `finally` runs
whether it succeeds or fails. Use `raise` to signal an invalid operation.

For application-specific errors, define a class that inherits from
`Exception`:

```python
class InsufficientFundsError(Exception):
    """Raised when an account cannot cover a withdrawal."""
```

**Exercise:** Ask for a number and handle invalid text, negative values, and
valid values separately.

---

## Lesson 11: Files, Paths, and Context Managers

Use `pathlib.Path` for paths. Use a context manager (`with`) to ensure a file
is closed even if an error occurs:

```python
from pathlib import Path

path = Path("notes.txt")
path.write_text("Study Python\n", encoding="utf-8")

with path.open(encoding="utf-8") as file:
    contents = file.read()

print(contents)
```

Use `"r"` to read, `"w"` to replace/create, `"a"` to append, and `"x"` to
create only if the file does not exist. Text mode is the default; binary data
uses `"rb"`/`"wb"`. Specify an encoding for text files.

A context manager manages setup and cleanup. The `with` statement is used for
files, locks, temporary resources, and user-defined context managers.

**Exercise:** Read a text file and count its lines and words. Handle the case
where the file does not exist.

---

## Lesson 12: Object-Oriented Programming

Object-oriented programming (OOP) groups state and behavior into objects.
Python is multi-paradigm: classes are useful, but functions and built-in data
structures are often simpler. Use a class when it makes a concept, invariant,
or shared behavior clearer.

### The four common OOP ideas

- **Encapsulation:** keep state and operations together and protect important
  invariants through methods and properties.
- **Abstraction:** provide a small useful interface without requiring callers
  to know every implementation detail.
- **Inheritance:** derive a specialized class from a base class when the
  derived type truly is a kind of the base type.
- **Polymorphism:** let different objects provide the same operation so the
  caller can use them without checking their concrete class.

### Instances, initialization, and instance methods

`__init__` initializes an already-created instance. `self` is the conventional
name for the instance parameter; Python passes it when an instance method is
called:

```python
class Dog:
    def __init__(self, name: str):
        self.name = name

    def speak(self) -> str:
        return f"{self.name} says woof"


dog = Dog("Rex")
print(dog.speak())
```

### Encapsulation with properties and validation

Python does not generally enforce private instance attributes. A single
leading underscore (such as `_balance`) signals “internal; do not use
directly” by convention. A property lets a class expose a stable attribute
interface while validating updates:

```python
class BankAccount:
    def __init__(self, owner: str, opening_balance: int = 0):
        if opening_balance < 0:
            raise ValueError("Opening balance cannot be negative")
        self.owner = owner
        self._balance = opening_balance

    @property
    def balance(self) -> int:
        return self._balance

    def deposit(self, amount: int) -> None:
        if amount <= 0:
            raise ValueError("Deposit must be positive")
        self._balance += amount

    def withdraw(self, amount: int) -> None:
        if amount <= 0 or amount > self._balance:
            raise ValueError("Invalid withdrawal")
        self._balance -= amount


account = BankAccount("Kai", 50)
account.deposit(10)
print(account.balance)
```

For truly immutable objects, use design constraints such as frozen
dataclasses, while remembering that nested mutable values may remain mutable.
Double-leading underscores trigger name mangling; they are not a security
mechanism.

### Class methods, static methods, and dataclasses

An instance method receives `self`. A class method receives the class as `cls`
and is often used as an alternate constructor. A static method receives
neither automatically and is a namespaced function:

```python
class Account:
    def __init__(self, owner: str):
        self.owner = owner

    @classmethod
    def from_record(cls, record: dict[str, str]) -> "Account":
        return cls(record["owner"])

    @staticmethod
    def currency_name() -> str:
        return "dollars"
```

Use `@dataclass` for classes primarily storing data; it can generate methods
such as `__init__` and `__repr__`:

```python
from dataclasses import dataclass


@dataclass
class Book:
    title: str
    author: str
    pages: int = 0
```

### Inheritance, overriding, and polymorphism

```python
class SavingsAccount(BankAccount):
    def __init__(self, owner: str, opening_balance: int, interest_rate: float):
        super().__init__(owner, opening_balance)
        self.interest_rate = interest_rate

    def apply_interest(self) -> None:
        interest = int(self.balance * self.interest_rate)
        if interest:
            self.deposit(interest)


class CheckingAccount(BankAccount):
    def withdraw(self, amount: int) -> None:
        print("Processing checking withdrawal")
        super().withdraw(amount)


accounts: list[BankAccount] = [
    SavingsAccount("Mina", 100, 0.02),
    CheckingAccount("Ari", 80),
]
for item in accounts:
    item.withdraw(10)
    print(item.owner, item.balance)
```

`super()` delegates to the next class in the method resolution order (MRO).
Overriding changes or extends inherited behavior. The loop demonstrates
polymorphism: each account supplies the `withdraw` behavior, and the caller
uses the same interface.

Python supports multiple inheritance and uses C3 method resolution order to
decide which implementation is found first. Multiple inheritance can make
design harder to understand; use it carefully and learn cooperative `super()`
before building deep hierarchies.

### Composition and protocols

Composition means one object contains or uses another object to do its work.
It often produces looser coupling than inheritance. Python also supports
duck typing: code can use an object based on the operations it supports.
`typing.Protocol` can describe such an interface for static type checkers
without requiring a shared base class.

```python
class Printer:
    def print_text(self, text: str) -> str:
        return f"Printed: {text}"


class Report:
    def __init__(self, title: str, printer: Printer):
        self.title = title
        self.printer = printer

    def print(self) -> str:
        return self.printer.print_text(self.title)
```

Prefer composition when a relationship means “uses” rather than “is a.”

### Special methods and object model

Special methods customize built-in operations:

- `__repr__` provides a developer-focused representation.
- `__str__` provides a user-friendly string.
- `__eq__` defines equality.
- `__len__` supports `len(value)`.
- `__iter__` and `__next__` support iteration.
- `__enter__` and `__exit__` support `with`.
- `__getitem__` supports indexing.

Python resolves many operations through these methods. Implement them when
your class should behave naturally with a built-in operation, not just to add
more methods.

### OOP exercises

1. Add a transfer method to the account example. Invalid transfers should not
   partially change either account.
2. Create two notification classes with a common `send(message)` method and
   write caller code that works with either object.
3. Model an order that contains line items using composition.
4. Add `__repr__` or a dataclass to a class and write tests for its behavior.
5. Explain whether a new class relationship is “is a” or “uses a,” then
   choose inheritance or composition accordingly.

---

## Lesson 13: Iterators, Generators, and Decorators

An iterable can produce an iterator. A `for` loop obtains values from an
iterator until it is exhausted. Generators provide values lazily:

```python
def count_up_to(limit: int):
    number = 1
    while number <= limit:
        yield number
        number += 1


for number in count_up_to(3):
    print(number)
```

A generator expression uses parentheses:
`squares = (number * number for number in range(1_000_000))`. It does not
create the entire list in memory at once.

A decorator takes a function and returns a replacement or wrapper. Decorators
are used for logging, registration, caching, and framework behavior:

```python
from functools import wraps


def announce(function):
    @wraps(function)
    def wrapper(*args, **kwargs):
        print(f"Calling {function.__name__}")
        return function(*args, **kwargs)

    return wrapper
```

Apply it with `@announce` immediately above a function definition. Learn
decorators after functions, closures, and `*args`/`**kwargs`.

**Exercise:** Write a generator that yields the lines of a file one at a time.

---

## Lesson 14: Useful Standard Library Modules

The standard library provides many tools without third-party installation:

- `pathlib`: filesystem paths.
- `json`: JSON encoding and decoding.
- `csv`: CSV reading and writing.
- `datetime`: dates and times.
- `re`: regular expressions.
- `collections`: `Counter`, `defaultdict`, `deque`, and more.
- `itertools`: efficient iterator building blocks.
- `statistics` and `math`: common numerical operations.
- `enum`: named constant sets.
- `logging`: configurable application logs.
- `argparse`: command-line arguments.
- `subprocess`: starting external programs.
- `sqlite3`: local SQLite databases.
- `unittest`: standard testing framework.

Example: count words in a string:

```python
from collections import Counter

words = "red blue red green".split()
counts = Counter(words)
print(counts["red"])
```

For dates and times, distinguish naive datetimes from timezone-aware
datetimes. Use timezone-aware values when representing real-world instants.

**Exercise:** Read a CSV file with `csv.DictReader` and calculate a summary.
Use `argparse` to accept the input filename.

---

## Lesson 15: Type Hints

Type hints document expected values and help static analysis tools catch
mistakes. Python usually does not enforce them automatically at runtime:

```python
def find_user(user_id: int) -> str | None:
    if user_id == 1:
        return "Ari"
    return None


scores: list[float] = [8.5, 9.0]
```

Useful annotations include `list[str]`, `dict[str, int]`, `str | None`,
`Iterable[int]`, and `Callable[[int], str]`. `TypedDict`, `Protocol`, and
generics support more complex interfaces. Prefer annotations that clarify
the public contract; do not annotate every temporary variable if it adds no
value.

**Exercise:** Add type hints to the functions in your earlier projects. Use a
static type checker such as mypy or pyright when the project benefits from
static checking.

---

## Lesson 16: Testing, Debugging, and Logging

Tests check behavior repeatedly. Python includes `unittest`; third-party
`pytest` is also widely used. A standard-library test:

```python
import unittest


def add(first: int, second: int) -> int:
    return first + second


class AddTests(unittest.TestCase):
    def test_adds_two_numbers(self):
        self.assertEqual(add(2, 3), 5)


if __name__ == "__main__":
    unittest.main()
```

Test normal behavior, boundary cases, invalid inputs, and failures. Keep tests
independent and deterministic. Use a debugger or `breakpoint()` to inspect
program state; use `logging` rather than scattered `print` calls in a
maintained application.

**Exercise:** Test the bank account class. Include successful deposits,
withdrawals, and rejected invalid operations.

---

## Lesson 17: Dependencies, Packaging, and Project Hygiene

Use a virtual environment per project. Declare project metadata and
dependencies in `pyproject.toml`; tools such as `pip`, `uv`, or Poetry can
manage environments and dependencies. Choose one workflow and follow its
documentation. Pin or lock dependency versions for reproducible applications.

Keep application code, tests, and configuration organized. Do not name files
after standard-library modules such as `email.py` or `typing.py`; doing so may
cause imports to resolve to your file instead of the standard library.

Use formatters and linters consistently. Common tools include Ruff, Black,
and isort; a project should choose a compatible configuration rather than
running every tool without a plan.

**Exercise:** Turn one earlier project into a package with a `pyproject.toml`,
tests, and a documented command for running it.

---

## Lesson 18: Concurrency and Asynchronous Programming

Concurrency means making progress on multiple tasks during overlapping
periods; parallelism means executing tasks at the same time. Choose the model
that fits the work:

- Ordinary synchronous code is simplest for straightforward tasks.
- `asyncio` is useful for many concurrent I/O operations.
- Threads can help with blocking I/O or APIs that are not asynchronous.
- Processes can use multiple CPU cores for CPU-heavy work, with extra
  communication and startup costs.

An `async def` function creates a coroutine. Run it with an event loop such as
`asyncio.run`:

```python
import asyncio


async def greet_after_delay(name: str) -> str:
    await asyncio.sleep(0.1)
    return f"Hello, {name}"


async def main():
    greetings = await asyncio.gather(
        greet_after_delay("Ari"),
        greet_after_delay("Kai"),
    )
    print(greetings)


asyncio.run(main())
```

`await` yields control while an awaitable is waiting, allowing other
asynchronous tasks to run. It does not make CPU-bound work automatically
parallel. Learn cancellation, timeouts, task lifetimes, and exception
propagation before using async code in a large application.

**Exercise:** Write two independent async tasks and run them concurrently.
Then run them sequentially and compare the elapsed time.

---

## Lesson 19: Performance, Security, and Reliability

### Performance

Write clear code, measure it, and optimize a demonstrated bottleneck. Learn
algorithmic complexity and choose appropriate data structures. For example,
set membership is generally a better fit than repeatedly scanning a long list
for membership checks.

Use `timeit` for small timing comparisons and `cProfile` for profiling a
program. Avoid relying on one timing run or optimizing code before measuring.

### Security and reliability

- Validate external input and handle expected failures explicitly.
- Do not use `eval` or `exec` on untrusted text.
- Do not build SQL queries by concatenating user input; use parameterized
  queries.
- Keep secrets out of source control; use suitable environment/configuration
  mechanisms and protect them.
- Avoid unsafe deserialization of untrusted data (for example, untrusted
  pickle files).
- Keep dependencies updated and install packages from trusted sources.
- Use timeouts and resource limits for external operations where appropriate.

**Exercise:** Review one project for input validation, error messages,
dependency handling, and accidental exposure of sensitive data.

---

## Capstone Projects

Build these in order, adding tests and a short README to each:

1. **Number guessing game:** input, conversion, conditions, loops, functions.
2. **Contact book:** dictionaries, lists, validation, file persistence.
3. **Text analyzer:** strings, files, `Counter`, command-line arguments.
4. **Expense tracker:** classes or dataclasses, dates, CSV/JSON, tests.
5. **Async service client:** `asyncio`, timeouts, errors, structured results.
6. **Final project:** package, type hints, tests, logging, documentation, and
   an appropriate third-party library.

## Self-Check

Try to explain each of these without looking:

- What is the difference between a list and a tuple?
- Why can changing a list through one name affect another name?
- What is the difference between `==` and `is`?
- Why should mutable default arguments be avoided?
- What does a context manager do?
- How does a generator differ from building a list?
- What does a type hint do, and what does it not do?
- When would you choose async I/O, threads, or processes?
- Why should external input be validated?
- How do you run a test and inspect a failure?

## Where to Go Next

After this course, choose a direction and study its ecosystem: web development,
data science, automation, scientific computing, machine learning, or systems
programming. Read the official Python documentation and the documentation for
each library you adopt. This course teaches a strong foundation; no single
document can cover every Python package or every advanced application area.
