# Errors

Raise, rescue, and define your own exceptions.

## The exercise

The tests in `test_errors.rb` fail on purpose. Your job is to make them pass.

Four functions in `main.rb` raise `NotImplementedError`. Implement them:

- `safe_divide(a, b)` -- returns `a / b`, but raises
  `ArgumentError("cannot divide by zero")` when `b` is zero
- `parse_score(text)` -- converts text with `Integer(text)`, but raises
  `InvalidScoreError("invalid score: <text>")` when the text is not a number
- `first_negative(numbers)` -- returns the first negative number, but raises
  `ArgumentError("no negative numbers")` when there is none
- `describe(error)` -- returns `"ClassName: message"`, for example
  `"ArgumentError: boom"`

The tools you need:

- `raise SomeError, "message"` -- raise with a message
- `begin` / `rescue SomeError => e` / `end` -- catch and inspect
- A custom error is just a subclass:

```ruby
class InvalidScoreError < StandardError; end
```

- `Integer(text)` raises `ArgumentError` when the text is not a number; rescue
  that and raise your own error in its place
- `error.message` and `error.class` -- inspect a rescued exception
- `assert_raises(SomeError) { ... }` -- assert that a block raises

Run the tests:

```
make test-errors
```

## What it covers

- Raising errors with `raise`
- Rescuing specific errors with `rescue`
- Defining custom exceptions by subclassing `StandardError`
- Translating one error into another (`Integer`'s `ArgumentError` into
  `InvalidScoreError`)
- Inspecting an exception's class and message
