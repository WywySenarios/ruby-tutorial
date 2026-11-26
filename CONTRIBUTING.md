# Contributing

Thanks for contributing. This repo is a small collection of Ruby tutorials, and
every change should keep it that way: small, self-contained, and runnable on
its own.

Each tutorial is an exercise. The committed code ships with stubbed functions
that raise `NotImplementedError`, and the tests fail; the reader's job is to
implement the stubs until `make test` passes. A tutorial that passes by default
has failed its purpose.

## Adding a new tutorial

Every tutorial lives in its own directory. Pick a short name for the topic --
`hello-world`, `slices`, `http-server` -- and create it:

```
mkdir tutorials/slices
```

Each tutorial directory has exactly three files:

- `main.rb` -- the runnable demo plus the functions the reader implements.
- `test_*.rb` -- one Minitest file that defines the exercise.
- `README.md` -- describes the tutorial.

No `Gemfile` or `Rakefile` is required. Minitest is bundled with Ruby; the
root `Makefile` discovers `tutorials/*/test_*.rb` automatically.

Now write the tutorial. While you write, keep these rules in mind:

- Use only the standard library. Don't add gems; the reader should need no
  `bundle install`.
- Check the syntax with `ruby -c <file>` and run with warnings on:
  `ruby -w <file>`.
- Write at least one test file. The tests define the exercise -- they describe
  the behavior the reader must implement.
- Write for a reader, not for the machine. This is teaching material -- clarity
  beats cleverness.
- Avoid APIs newer than Ruby 2.6 unless the README says otherwise.

Build the tutorial until your intended solution passes `make test-<name>`, then
stub it: replace the parts the reader should write with `raise
NotImplementedError` so the committed tutorial fails its tests. That failing
state is the exercise.

Verify the stubbed state behaves as intended:

```
ruby -c tutorials/<name>/main.rb
ruby -w tutorials/<name>/main.rb
make test-<name>   # expected: FAIL -- that is the exercise
```

## Checking your work

From the repo root, run the checks:

```
ruby -c tutorials/<name>/main.rb
ruby -w tutorials/<name>/main.rb
make test-<name>   # expected: FAIL while the exercise is unsolved
```

`ruby -c` should print `Syntax OK`. `ruby -w` should print nothing beyond the
script's own output. `make test-<name>` should fail -- a tutorial that passes by
default is not an exercise.

The pre-commit hooks deliberately do not run the tests. Tests fail on purpose in
this repo, so running them on every commit would block all work. Verify the
tests yourself.

Then run the full set of pre-commit hooks once:

```
pre-commit run --all-files
```

If you haven't set up pre-commit yet, follow the Installation section in the
README. The hooks run automatically on every `git commit`, so fixing things now
saves you a failed commit later.

Common failure and what it means:

- The `ruby-syntax` hook fails: the file does not parse. Run `ruby -c <file>`
  to see the error.
- The `ruby-warnings` hook fails: `ruby -w -c <file>` printed a warning. Fix it;
  dead code and shadowed variables are not welcome in teaching material.
- The `end-of-file-fixer` hook modified files: re-stage them.

## Updating the README

Add a row for your tutorial to the Tutorials table in `README.md`. Use the same
two-column format as the existing rows: directory link and a short topic
description.

## Fixing an existing tutorial

Same workflow as adding one, minus the README row (unless the fix changes what
the tutorial covers). Run the checks, run the hooks, done.

## Opening a pull request

- One tutorial, or one fix, per PR.
- Keep the diff inside `tutorials/<name>/` unless the README table needs a new
  row.
- Say in the PR description what the tutorial teaches, or what bug you fixed
  and how you verified it.
