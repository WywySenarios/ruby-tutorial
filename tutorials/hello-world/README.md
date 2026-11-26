# Hello World

An introduction to a Ruby script and the basic and composite data types.

## The exercise

The tests in `test_hello_world.rb` fail on purpose. Your job is to make them
pass.

Each exercise function in `main.rb` raises `NotImplementedError`. Return the
value the test expects:

- `greeting` -- the string `"Hello, World!"`
- `ready?` -- the boolean `true`
- `count` -- the integer `42`
- `pi` -- the float `3.14159`
- `half(n)` -- `n` divided by `2.0`, so `half(5)` is `2.5` and not the
  truncated `2` that integer division would give
- `nothing` -- `nil`
- `color` -- the symbol `:blue`
- `names` -- the array `["Ada", "Alan"]`
- `scores` -- the hash `{"alice" => 90, "bob" => 85}`
- `countdown` -- the range `1..3`
- `ada` -- the `Person` struct with name `"Ada"` and age `36`

Implement them, then run the tests:

```
make test-hello-world
```

You can also run the demo directly once the functions are implemented:

```
ruby tutorials/hello-world/main.rb
```

## What it covers

- A script that calls one exercise function per type
- Basic types: `String`, `Integer`, `Float`, `Symbol`, booleans, and `nil`
- Numeric conversion: `5 / 2` is `2`, but `5 / 2.0` is `2.5`
- Composite types: array, hash, range, and `Struct`
- Why `__FILE__ == $PROGRAM_NAME` keeps the demo from running under the tests
