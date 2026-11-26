# Loops

Try the many ways Ruby iterates.

## The exercise

The tests in `test_loops.rb` fail on purpose. Your job is to make them pass.

Six functions in `main.rb` raise `NotImplementedError`. Implement them:

- `count_up(n)` -- `[1, 2, ..., n]`
- `countdown(n)` -- `[n, n - 1, ..., 1]`
- `sum_to(n)` -- `1 + 2 + ... + n`, using a `while` loop
- `evens_up_to(n)` -- the even numbers from `2` through `n`
- `repeat(word, times)` -- an array of `word` repeated `times`:
  `repeat("hi", 3)` is `["hi", "hi", "hi"]`
- `fizzbuzz(n)` -- the classic sequence for `1..n`: multiples of three are
  `"Fizz"`, multiples of five are `"Buzz"`, multiples of both are
  `"FizzBuzz"`, everything else is its string form

The tools you need:

- `Integer#times` -- `3.times { |i| ... }` yields `0, 1, 2`
- `Integer#upto` / `Integer#downto` -- inclusive counting up or down
- `Integer#step` -- `step(2)` for every other number
- `while` and `until` -- condition-driven loops
- `Array#map` and `case`/`when` -- the usual way to build `fizzbuzz`

For `fizzbuzz`, check "both" before either single case, because the first
matching `when` wins:

```ruby
case
when (i % 15).zero? then "FizzBuzz"
when (i % 3).zero?  then "Fizz"
when (i % 5).zero?  then "Buzz"
else i.to_s
end
```

Run the tests:

```
make test-loops
```

## What it covers

- `each`, `times`, `upto`, `downto`, and `step`
- `while` and `until`
- Building arrays with `map`
- Branching with `case`/`when`
- Why ordering matters when multiple conditions can match
