# Strings

Build and reshape strings without reaching for string concatenation where a
better tool exists.

## The exercise

The tests in `test_strings.rb` fail on purpose. Your job is to make them pass.

Five functions in `main.rb` raise `NotImplementedError`. Implement them:

- `join(words, sep)` -- joins the words with `sep`:
  `join(["go", "is", "fun"], " ")` returns `"go is fun"`
- `repeat(word, times)` -- repeats the word:
  `repeat("ha", 3)` returns `"hahaha"`
- `list_items(items)` -- formats a bullet list, one `- ` item per line with no
  trailing newline: `list_items(["apples", "bananas"])` returns
  `"- apples\n- bananas"`
- `announce(name, score)` -- formats a sentence:
  `announce("Alice", 95)` returns `"Alice scored 95"`
- `reverse(s)` -- reverses a string, keeping multi-byte characters intact:
  `reverse("世界")` returns `"界世"`

The methods you need:

- `Array#join(sep)` -- joins elements with a separator
- `String#*` -- repeats a string: `"ha" * 3` is `"hahaha"`
- `String#<<` -- appends in place
- `String#reverse` -- reverses characters

Run the tests:

```sh
make test-strings
```

## What it covers

- `Array#join` and separator handling
- `String#*` for repetition
- Building strings in place with `<<`
- String interpolation with `#{}`
- Character-aware reversal with `String#reverse`
