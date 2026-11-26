# Arrays

Transform lists with blocks instead of hand-written loops.

## The exercise

The tests in `test_arrays.rb` fail on purpose. Your job is to make them pass.

Six functions in `main.rb` raise `NotImplementedError`. Implement them:

- `sorted(nums)` -- ascending order: `sorted([3, 1, 2])` is `[1, 2, 3]`
- `sorted_desc(nums)` -- descending order, using a block with `<=>`:
  `sorted_desc([3, 1, 2])` is `[3, 2, 1]`
- `by_length(words)` -- shortest to longest:
  `by_length(["ccc", "a", "bb"])` is `["a", "bb", "ccc"]`
- `doubled(nums)` -- each number times two: `doubled([1, 2, 3])` is
  `[2, 4, 6]`
- `evens(nums)` -- only even numbers: `evens([1, 2, 3, 4])` is `[2, 4]`
- `frequencies(words)` -- a hash counting occurrences:
  `frequencies(["a", "b", "a"])` is `{"a" => 2, "b" => 1}`

The methods you need:

- `Array#sort` -- default ordering
- `Array#sort_by` -- order by a computed key: `sort_by { |word| word.length }`
- `Array#sort` with a block -- custom comparison: `{ |a, b| b <=> a }`
- `Array#map` -- transform every element
- `Array#select` -- keep elements whose block is truthy
- `each_with_object` with `Hash.new(0)` -- count occurrences without an
  explicit accumulator:

```ruby
words.each_with_object(Hash.new(0)) { |word, counts| counts[word] += 1 }
```

The spaceship operator `<=>` returns `-1`, `0`, or `1`; `sort` and `sort_by`
use it under the hood.

Run the tests:

```
make test-arrays
```

## What it covers

- Sorting with `sort` and `sort_by`
- Writing a comparison block with `<=>`
- Transforming with `map`
- Filtering with `select`
- Counting into a hash with `each_with_object` and `Hash.new(0)`
