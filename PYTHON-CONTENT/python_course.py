"""
PYTHON COURSE — an executable, commented guide to core Python.

Target: Python 3.11+
Run:    python python_course.py

Read this file from top to bottom. Each section explains a concept, then uses
small examples. The examples are deliberately local and do not access the
network or change files. For deeper explanations and exercises, see the
companion Python-Course.md in this folder.

No single file can contain every Python feature, standard-library API, or
third-party package. This guide covers the language foundations and the
important areas to study next.
"""

from __future__ import annotations

import asyncio
import copy
import csv
import json
import math
import re
import statistics
from collections import Counter
from dataclasses import dataclass
from datetime import datetime, timezone
from decimal import Decimal
from enum import Enum
from io import StringIO
from pathlib import Path
from typing import Callable, Iterable, Iterator, Protocol, TypeVar


# ---------------------------------------------------------------------------
# 1. Python, syntax, names, and values
# ---------------------------------------------------------------------------
#
# Python is a high-level, general-purpose language. CPython is its most common
# implementation. Python runs in an interpreter; indentation defines blocks.
# Use four spaces per indentation level. A colon introduces a block, and `#`
# begins a comment. Names are case-sensitive.
#
# Use snake_case for variables and functions, PascalCase for classes, and
# UPPER_SNAKE_CASE for constants by convention. Python does not make a name
# truly constant just because it is uppercase.

COURSE_TITLE = "Python"


def demo_values() -> None:
    """Show variables, built-in types, identity, equality, and mutability."""
    learner_name = "Ari"             # str: immutable Unicode text
    lesson_count = 3                  # int: arbitrary-precision integer
    completion = 0.75                 # float: binary floating-point
    exact_amount = Decimal("0.10")    # decimal arithmetic for exact decimals
    is_learning = True                # bool: a subclass of int
    missing_value = None              # the single None value
    complex_number = 2 + 3j           # complex

    print("Values:", learner_name, lesson_count, completion, exact_amount)
    print("Types:", type(is_learning).__name__, type(complex_number).__name__)
    print("Identity check:", missing_value is None)

    # Assignment binds a name to an object. It does not copy a mutable object.
    original = [1, 2]
    alias = original
    alias.append(3)
    print("Shared reference:", original)  # [1, 2, 3]

    shallow_copy = original.copy()
    deep_copy = copy.deepcopy({"items": original})
    print("Copies:", shallow_copy, deep_copy)

    # `==` compares values; `is` checks whether two names are the same object.
    print("Equality:", [1, 2] == [1, 2])
    print("Truthiness:", bool(""), bool([]), bool("Python"))

    # `None` should usually be tested with `is None`, not equality.
    if missing_value is None:
        print("No value was supplied")


# ---------------------------------------------------------------------------
# 2. Numbers, operators, conversion, and strings
# ---------------------------------------------------------------------------
#
# Common arithmetic operators: +, -, *, /, // (floor division), % (remainder),
# and ** (power). Comparisons include ==, !=, <, <=, >, >=. Boolean operators
# are `and`, `or`, and `not`; they short-circuit and may return an operand.
#
# int("12"), float("2.5"), str(12), and bool(value) convert values. Invalid
# conversions raise exceptions. `input()` always returns str, so convert it.
# Float values approximate many decimal fractions; use Decimal constructed
# from strings for exact decimal calculations such as money.


def demo_numbers_and_strings() -> None:
    quantity = int("12")
    print("Arithmetic:", quantity + 3, quantity / 2, quantity // 5, quantity % 5)
    print("Comparisons:", quantity >= 10, quantity == 12)
    print("Short-circuit fallback:", "" or "default")
    maybe_value: int | None = None
    print(
        "None fallback:",
        maybe_value if maybe_value is not None else "missing",
    )

    first_name = "Ada"
    greeting = f"Hello, {first_name}!"
    print("String:", greeting, greeting.upper(), greeting.replace("Ada", "Sam"))
    print("Slice:", "Python"[1:4], "Python"[-1])

    # Strings are immutable; methods return new strings.
    padded = "  text  "
    print("Trimmed copy:", padded.strip(), "original:", repr(padded))

    price = Decimal("0.10") + Decimal("0.20")
    print("Exact decimal:", price)
    print("Math:", math.sqrt(81), math.ceil(2.1), math.isfinite(float("inf")))

    # A basic regular expression search. Patterns can be compiled and reused.
    digits = re.findall(r"\d+", "lesson 4 has 12 examples")
    print("Regex matches:", digits)


# ---------------------------------------------------------------------------
# 3. Decisions, pattern matching, loops, and comprehensions
# ---------------------------------------------------------------------------


def demo_control_flow() -> None:
    score = 82
    if score >= 90:
        grade = "A"
    elif score >= 80:
        grade = "B"
    else:
        grade = "Keep practicing"
    print("If/elif/else:", grade)

    # `match` is structural pattern matching (Python 3.10+).
    command = ("move", 3)
    match command:
        case ("move", distance):
            print("Match:", f"Move {distance} steps")
        case _:
            print("Match:", "Unknown command")

    for number in range(3):  # range excludes its stop value
        print("For loop:", number)

    attempts = 0
    while attempts < 2:
        attempts += 1
    print("While loop:", attempts)

    # `for...else`'s else block runs only if the loop did not break.
    for candidate in (2, 4, 6):
        if candidate % 2:
            print("Found odd value:", candidate)
            break
    else:
        print("Loop else:", "No odd values")

    names = ["Mina", "Kai"]
    for index, name in enumerate(names, start=1):
        print("Enumerate:", index, name)
    for name, result in zip(names, ("pass", "practice")):
        print("Zip:", name, result)

    squares = [number * number for number in range(5)]
    even_squares = [square for square in squares if square % 2 == 0]
    print("Comprehensions:", squares, even_squares)


# ---------------------------------------------------------------------------
# 4. Core collection types
# ---------------------------------------------------------------------------
#
# list: ordered and mutable
# tuple: ordered and immutable (its contained objects may still be mutable)
# dict: insertion-ordered mapping from hashable keys to values
# set: mutable collection of unique hashable values
# frozenset: immutable set
#
# Indexes start at zero. Negative indexes count backward. Slices use
# start:stop:step, with the stop excluded. Lists and dictionaries are mutable;
# tuples, strings, and numbers are immutable.


def demo_collections() -> None:
    tasks = ["read", "practice"]
    tasks.append("review")
    tasks[0] = "study"
    print("List:", tasks, tasks[-1], tasks[0:2])

    point = (4, 9)
    x_coordinate, y_coordinate = point  # tuple unpacking
    print("Tuple:", x_coordinate, y_coordinate)

    learner = {"name": "Ari", "lessons": 3}
    learner["active"] = True
    print("Dictionary lookup:", learner["name"], learner.get("missing", "n/a"))
    for key, value in learner.items():
        print("Dictionary item:", key, value)

    unique_numbers = {1, 2, 2, 3}
    other_numbers = {3, 4}
    print("Set:", unique_numbers, "union:", unique_numbers | other_numbers)
    print("Intersection:", unique_numbers & other_numbers)

    # Unpacking works with iterables and mappings.
    first, *middle, last = [10, 20, 30, 40]
    print("Unpacking:", first, middle, last)
    merged = {**learner, "lessons": 4}
    print("Dictionary unpacking:", merged)

    # Counter is useful for frequency counts; defaultdict is useful when each
    # key should start with a default value.
    counts = Counter("banana")
    print("Counter:", counts["a"])


# ---------------------------------------------------------------------------
# 5. Functions, arguments, scope, and closures
# ---------------------------------------------------------------------------
#
# `def` creates a function. Parameters are local names. `return` provides a
# result; if omitted, a function returns None. Type annotations document
# intended types and help tools, but Python does not generally enforce them.
#
# Function parameters can be positional-only (before /), positional or
# keyword, keyword-only (after *), or collected with *args and **kwargs.
# Avoid mutable default values: defaults are evaluated once at definition.


def describe_person(name: str, /, age: int = 0, *, active: bool = True) -> str:
    """Return a short description using positional and keyword-only params."""
    status = "active" if active else "inactive"
    return f"{name}, age {age}, {status}"


def average(*numbers: float) -> float | None:
    """Return the average, or None when no numbers are supplied."""
    if not numbers:
        return None
    return sum(numbers) / len(numbers)


def safe_append(item: str, items: list[str] | None = None) -> list[str]:
    """Use None as the default rather than sharing a mutable default list."""
    if items is None:
        items = []
    items.append(item)
    return items


def make_counter() -> Callable[[], int]:
    """Return a closure that remembers and increments its own count."""
    count = 0

    def next_count() -> int:
        nonlocal count
        count += 1
        return count

    return next_count


def demo_functions() -> None:
    print("Function:", describe_person("Ari", 25, active=True))
    print("Variadic args:", average(3, 6, 9))
    print("Safe default:", safe_append("Python"), safe_append("coding"))

    counter_a = make_counter()
    counter_b = make_counter()
    print("Closures:", counter_a(), counter_a(), counter_b())

    # A lambda is a small expression function. Prefer `def` for named,
    # multi-step, or documented behavior.
    words = ["pear", "fig", "watermelon"]
    print("Sorted by length:", sorted(words, key=lambda word: len(word)))


# ---------------------------------------------------------------------------
# 6. Iterators, generators, and decorators
# ---------------------------------------------------------------------------
#
# An iterable can provide an iterator. A for loop repeatedly requests values
# until the iterator is exhausted. Generators use yield to produce values
# lazily rather than constructing the full result in memory.


def count_up_to(limit: int) -> Iterator[int]:
    number = 1
    while number <= limit:
        yield number
        number += 1


def announce(function: Callable[..., str]) -> Callable[..., str]:
    """A simple decorator that wraps another function."""
    from functools import wraps

    @wraps(function)
    def wrapper(*args: object, **kwargs: object) -> str:
        print("Decorator:", f"Calling {function.__name__}")
        return function(*args, **kwargs)

    return wrapper


@announce
def make_message(name: str) -> str:
    return f"Hello, {name}"


def demo_iteration_and_decorators() -> None:
    print("Generator:", list(count_up_to(4)))
    print("Decorated function:", make_message("Python learner"))


# ---------------------------------------------------------------------------
# 7. Classes, dataclasses, properties, and inheritance
# ---------------------------------------------------------------------------
#
# Classes define behavior and state. `self` refers to an instance. __init__
# initializes it. Prefer composition when objects can work together without
# an inheritance relationship.


@dataclass
class Book:
    title: str
    author: str
    pages: int = 0


class Account:
    """Example class with encapsulation, validation, and alternate creation."""

    def __init__(self, owner: str, balance: Decimal = Decimal("0.00")) -> None:
        self.owner = owner
        self._balance = balance

    @property
    def balance(self) -> Decimal:
        """Expose a read-only balance property."""
        return self._balance

    def deposit(self, amount: Decimal) -> None:
        if amount <= 0:
            raise ValueError("Deposit must be positive")
        self._balance += amount

    def withdraw(self, amount: Decimal) -> None:
        if amount <= 0 or amount > self._balance:
            raise ValueError("Invalid withdrawal")
        self._balance -= amount

    @classmethod
    def empty(cls, owner: str) -> Account:
        return cls(owner)

    @staticmethod
    def currency_name() -> str:
        return "decimal currency"


class SavingsAccount(Account):
    """Inheritance example with behavior specialized for savings."""

    def __init__(self, owner: str, interest_rate: float) -> None:
        super().__init__(owner)
        self.interest_rate = interest_rate

    def apply_interest(self) -> None:
        interest = self.balance * Decimal(str(self.interest_rate))
        if interest > 0:
            self.deposit(interest)


class CheckingAccount(Account):
    """Override a method while preserving base validation via super()."""

    def withdraw(self, amount: Decimal) -> None:
        print("Checking withdrawal")
        super().withdraw(amount)


class Library:
    """Composition example: a library contains and manages books."""

    def __init__(self) -> None:
        self._books: list[Book] = []

    def add_book(self, book: Book) -> None:
        self._books.append(book)

    def titles(self) -> list[str]:
        return [book.title for book in self._books]


def demo_classes() -> None:
    book = Book("Learning Python", "A. Writer", 300)
    account = Account.empty("Kai")
    account.deposit(Decimal("12.50"))
    savings = SavingsAccount("Mina", 0.02)
    savings.deposit(Decimal("100.00"))
    savings.apply_interest()

    # Polymorphism: caller uses the same withdraw operation on both account
    # types; the checking account overrides the base implementation.
    accounts: list[Account] = [savings, CheckingAccount("Ari", Decimal("80.00"))]
    for item in accounts:
        item.withdraw(Decimal("10.00"))
        print("Polymorphic account:", item.owner, item.balance)

    library = Library()
    library.add_book(book)

    print("Dataclass:", book)
    print("Class/property:", account.owner, account.balance)
    print("Static method:", Account.currency_name())
    print("Inheritance:", savings.owner, savings.interest_rate)
    print("Composition:", library.titles())


# ---------------------------------------------------------------------------
# 8. Exceptions, context managers, and files
# ---------------------------------------------------------------------------
#
# Exceptions report failures. Catch specific exceptions where recovery is
# possible; do not silently discard errors. `else` runs when try succeeds;
# `finally` always runs. `raise` signals an error to the caller.


class InvalidQuantityError(ValueError):
    """A domain-specific error for invalid quantities."""


def parse_quantity(text: str) -> int:
    try:
        quantity = int(text)
    except ValueError as error:
        raise InvalidQuantityError("Quantity must be an integer") from error

    if quantity < 0:
        raise InvalidQuantityError("Quantity cannot be negative")
    return quantity


def demo_errors_and_context_managers() -> None:
    try:
        quantity = parse_quantity("not a number")
    except InvalidQuantityError as error:
        print("Handled error:", error)
    else:
        print("Parsed quantity:", quantity)
    finally:
        print("Validation finished")

    # `with` enters and leaves a context manager, ensuring cleanup. StringIO is
    # an in-memory text stream, so this demo does not create a real file.
    with StringIO() as stream:
        stream.write("Study Python\n")
        print("Context-managed stream:", stream.getvalue().strip())


# Real file example (uncomment and adapt when you want to write a file):
# output_path = Path("notes.txt")
# output_path.write_text("Study Python\n", encoding="utf-8")
# with output_path.open(encoding="utf-8") as file:
#     print(file.read())
#
# Use pathlib.Path for paths and specify text encodings. File operations can
# fail, so catch expected errors such as FileNotFoundError or PermissionError.


# ---------------------------------------------------------------------------
# 9. Modules, packages, and the standard library
# ---------------------------------------------------------------------------
#
# A module is a .py file. `import math` imports a module; `from pathlib import
# Path` imports a selected name. Avoid wildcard imports and filenames that
# shadow standard modules (for example json.py or typing.py).
#
# Packages organize modules in directories. Use an entry-point guard so a
# module can be imported without running its command-line behavior:
#
#     if __name__ == "__main__":
#         main()
#
# Common standard-library modules include pathlib, json, csv, datetime, re,
# collections, itertools, math, statistics, enum, argparse, logging, unittest,
# subprocess, sqlite3, and asyncio.


def demo_standard_library() -> None:
    # JSON handles common data values, not arbitrary Python objects.
    encoded = json.dumps({"course": COURSE_TITLE, "lessons": [1, 2, 3]})
    print("JSON:", json.loads(encoded))

    # CSV module example using an in-memory stream.
    csv_text = "name,score\nAri,90\nKai,85\n"
    rows = list(csv.DictReader(StringIO(csv_text)))
    print("CSV rows:", rows)

    print("Statistics:", statistics.mean([2, 4, 6]))
    print("Path suffix:", Path("lesson.py").suffix)

    # Use timezone-aware datetimes for real instants in time.
    now_utc = datetime.now(timezone.utc)
    print("UTC date:", now_utc.date())


# ---------------------------------------------------------------------------
# 10. Type hints and protocols
# ---------------------------------------------------------------------------
#
# Type hints document the expected interface and enable static analysis.
# Python does not normally enforce them at runtime. Built-in generic syntax
# such as list[str] and dict[str, int] is supported in Python 3.9+; `|` unions
# are supported in Python 3.10+.

T = TypeVar("T")


def first_or_none(values: Iterable[T]) -> T | None:
    for value in values:
        return value
    return None


class HasTitle(Protocol):
    title: str


def print_title(value: HasTitle) -> None:
    print("Protocol value:", value.title)


def demo_types() -> None:
    print("Generic:", first_or_none([10, 20, 30]))
    print_title(Book("Python", "A. Writer"))


# ---------------------------------------------------------------------------
# 11. Async, threads, processes, and the GIL
# ---------------------------------------------------------------------------
#
# Concurrency overlaps work; parallelism runs work at the same time. Asyncio
# is useful for many I/O-bound operations. Threads can help with blocking I/O.
# Processes can use multiple CPU cores for CPU-heavy work but have extra costs.
# Async code does not automatically make CPU-heavy calculations faster.


async def delayed_greeting(name: str) -> str:
    await asyncio.sleep(0.01)
    return f"Hello, {name}"


async def async_demo() -> None:
    greetings = await asyncio.gather(
        delayed_greeting("Ari"),
        delayed_greeting("Mina"),
    )
    print("Async results:", greetings)


# CPython's Global Interpreter Lock (GIL) affects execution of Python bytecode
# in threads in common CPython builds. It does not mean threads are useless:
# they can still be useful for I/O. Other Python implementations and future
# builds may differ. Measure real workloads before selecting a concurrency tool.


# ---------------------------------------------------------------------------
# 12. Testing, debugging, logging, packaging, and project structure
# ---------------------------------------------------------------------------
#
# Test behavior and edge cases. Python includes unittest; pytest is a popular
# third-party test framework. Example test file:
#
#     import unittest
#
#     def add(a: int, b: int) -> int:
#         return a + b
#
#     class AddTests(unittest.TestCase):
#         def test_add(self) -> None:
#             self.assertEqual(add(2, 3), 5)
#
# Run tests with `python -m unittest`. Use breakpoint() or an IDE debugger to
# inspect state. Use logging in maintained applications instead of relying on
# many print calls.
#
# A typical project separates package code and tests. Use a virtual
# environment per project, declare dependencies in pyproject.toml, and use
# pip or another documented package manager. Keep lock files consistent with
# the selected workflow. Do not commit secrets or generated environment dirs.
#
# Formatting/linting/type-check tools include Ruff, Black, mypy, and pyright.
# Choose and configure tools for the project instead of adding them blindly.


# ---------------------------------------------------------------------------
# 13. Security, reliability, and performance
# ---------------------------------------------------------------------------
#
# - Treat files, user input, network data, and environment values as untrusted.
# - Validate inputs and give useful errors; client validation is not a security
#   boundary for a server.
# - Never use eval/exec on untrusted strings.
# - Use parameterized database queries, not SQL string concatenation.
# - Do not unpickle untrusted data.
# - Keep passwords and API secrets out of source code and version control.
# - Use timeouts and resource limits for external operations.
# - Prefer clear code first; profile before optimizing.
# - Choose data structures and algorithms that fit the workload.
#
# Python uses automatic memory management. Names reference objects; objects
# become eligible for reclamation when no longer reachable. CPython commonly
# uses reference counting plus cyclic garbage collection, but exact memory
# behavior is implementation-specific. Avoid depending on immediate cleanup.


# ---------------------------------------------------------------------------
# 14. Practice projects and further study
# ---------------------------------------------------------------------------
#
# Build projects in order:
# 1. Number guessing game: input, conversion, branches, loops, functions.
# 2. Contact book: dictionaries, validation, JSON/file persistence.
# 3. Text analyzer: strings, files, Counter, command-line arguments.
# 4. Expense tracker: dataclasses, dates, CSV, tests, type hints.
# 5. Async service client: asyncio, timeouts, cancellation, error handling.
# 6. Package a final project with tests, logging, and documentation.
#
# Additional areas to explore when your projects need them:
# web development, databases, data science, NumPy/pandas, scientific
# computing, machine learning, GUI programming, networking, subprocesses,
# C extensions, descriptors, metaclasses, ASTs, and interpreter internals.
# The ecosystem has far more third-party libraries than one tutorial can cover.


def main() -> None:
    """Run the small, side-effect-safe examples in this tutorial."""
    print(f"\n=== {COURSE_TITLE} course examples ===")
    demo_values()
    demo_numbers_and_strings()
    demo_control_flow()
    demo_collections()
    demo_functions()
    demo_iteration_and_decorators()
    demo_classes()
    demo_errors_and_context_managers()
    demo_standard_library()
    demo_types()
    asyncio.run(async_demo())
    print("=== End of examples; continue with the practice projects ===")


if __name__ == "__main__":
    main()
