# Ruby Tutorials

A collection of small, self-contained Ruby tutorials. Each tutorial lives in its own directory under `tutorials/` and is runnable on its own.

Each tutorial is an exercise: the code you get has stubbed functions and failing tests. Implement the stubs until `make test` passes.

## Layout

```text
tutorials/
├── <name>/
│   ├── main.rb        # runnable demo and the exercise functions
│   ├── test_*.rb      # tests, failing until the exercise is solved
│   └── README.md      # describes the tutorial
└── ...
```

## Tutorials

| Directory                             | Topic                                                                        |
| ------------------------------------- | ---------------------------------------------------------------------------- |
| [hello-world](tutorials/hello-world/) | Basic data types: strings, numbers, symbols, arrays, hashes, ranges, structs |
| [strings](tutorials/strings/)         | Building strings with `<<`, `String#*`, `join`, and interpolation            |
| [arrays](tutorials/arrays/)           | Sorting, mapping, and filtering with blocks                                  |
| [loops](tutorials/loops/)             | `each`, `times`, `upto`, `downto`, `step`, `while`, `until`                  |
| [errors](tutorials/errors/)           | Raising, rescuing, and defining custom exceptions                            |
| [classes](tutorials/classes/)         | Instantiation, visibility, inheritance, modules, and interface substitutes   |

## Installation

### Ruby

The exercises target Ruby 2.6 or newer and use only the standard library, so the
Ruby that ships with macOS is enough. To install a newer Ruby, see
[ruby-lang.org](https://www.ruby-lang.org/en/documentation/installation/).

Minitest is bundled with Ruby, so there is nothing to install and no
`bundle install` step.

### pre-commit

Install [pre-commit](https://pre-commit.com).

Run `pre-commit` in repo root to initialize the git hooks.

Note: usually pre-commit and/or pre-push runs tests. This repo does not, because
the tutorials are red by default.

## Useful Commands

A non-exhaustive list of useful commands to know:

- `make test` (run every tutorial; fails while exercises are unsolved)
- `make test-<name>` (run one tutorial, e.g. `make test-hello-world`)
- `ruby -c <file>` (syntax check)
- `ruby -w <file>` (run with warnings)
- `pre-commit run --all-files` (pre-commit git hook)
