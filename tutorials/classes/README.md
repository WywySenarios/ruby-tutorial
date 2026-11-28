# Classes

Model data and behavior together: create objects, protect their state, and share
code through inheritance and modules.

## The exercise

The tests in `test_classes.rb` fail on purpose. Your job is to make them pass.

The stubs in `main.rb` raise `NotImplementedError`. Implement them:

- `Counter` -- starts at zero; `increment` and `decrement` change the value, and
  `value` exposes it
- `Describable` -- a mixin; `describe` returns `"<ClassName> <to_s>"`, so
  `Point.new(1, 2).describe` is `"Point (1, 2)"` and
  `Version.new(1, 2).describe` is `"Version 1.2"`
- `Point` -- holds `x` and `y`, readable and writable; `to_s` returns
  `"(<x>, <y>)"`, so `Point.new(1, 2).to_s` is `"(1, 2)"`; `==` compares
  coordinates
- `Account` -- see [Account in detail](#account-in-detail) below
- `Shape` -- the abstract base; `Rectangle` and `Square` implement `area`
  (`width * height`; a `Square` passes its side to `Rectangle` twice)
- `Version` -- holds `major` and `minor`; `to_s` returns `"1.2"`; `<=>`
  compares `[major, minor]`, so versions sort naturally

### Account in detail

`Account` is the largest exercise, so here is the full contract. The tests
assert the exact error class and message, not just that something was raised.

- `Account.new(owner, balance = 0)` -- `owner` is a string; `balance` defaults to
  `0`. Increment the class variable `@@count` on every call so `Account.count`
  stays accurate. Expose `owner` and `balance` with `attr_reader`.
- `deposit(amount)` -- add `amount` to the balance. If `amount` is not positive
  (`amount <= 0`), raise `ArgumentError, "amount must be positive"`.
- `withdraw(amount)` -- run the same positivity check, then raise
  `ArgumentError, "insufficient funds"` when `amount > balance`; otherwise
  subtract `amount`.
- `richer_than?(other)` -- true when this account's balance is greater than
  `other`'s. Read `other.net_worth`.
- `net_worth` -- `protected`; returns the balance.
- `ensure_positive(amount)` -- `private`; raises the "amount must be positive"
  `ArgumentError` unless `amount > 0`. `deposit` and `withdraw` call it without a
  receiver.
- `Account.count` -- returns `@@count`.
- `Account.from_hash(attrs)` -- `attrs` is a hash (see [Hashes](#hashes)) with
  symbol keys: `:owner` is required and `:balance` defaults to `0`. Return a new
  `Account` with those values.

If a deposit or withdrawal is invalid, the error class is `ArgumentError` and
the message is exactly `"amount must be positive"` or `"insufficient funds"`.
Write it as `raise ArgumentError, "..."`.

## The tools you need

### Creating objects

- `class Name ... end` defines a class; `Name.new(args)` creates an instance.
- `def initialize(args)` runs on `new`. Assign to instance variables (`@x`) to
  keep state on the object.
- `attr_reader :x` generates a getter, `attr_writer :x` a setter, and
  `attr_accessor :x` both.

```ruby
class Point
  attr_accessor :x, :y

  def initialize(x, y)
    @x = x
    @y = y
  end
end
```

### Visibility

Ruby does have `public` and `private`, plus `protected`:

- `public` methods (the default) can be called from anywhere.
- `private` methods can only be called without an explicit receiver: from
  inside the object as `helper(arg)`, never as `other.helper(arg)`.
- `protected` methods can take an explicit receiver, but only from inside
  another instance of the same class. `Account#richer_than?` relies on this to
  read `other.net_worth`.

Mark the visibility below the method definitions:

```ruby
class Account
  def deposit(amount)
    ensure_positive(amount)
    @balance += amount
  end

  private

  def ensure_positive(amount)
    raise ArgumentError, "amount must be positive" unless amount > 0
  end
end
```

### Class methods and class state

- `def self.count` defines a class method, called as `Account.count`.
- `@@count` is a class variable shared by every instance. Increment it in
  `initialize` to count created objects.

### Hashes

`Account.from_hash` takes a hash: a collection of key/value pairs, written with
braces.

```ruby
{ owner: "Ada", balance: 100 }
```

The hash above has two symbol keys, `:owner` and `:balance`. `attrs[:owner]`
reads a value by key. `attrs.fetch(:owner)` also reads it, but raises `KeyError`
when the key is missing, and `attrs.fetch(:balance, 0)` returns `0` instead of
raising. The [hello-world](../hello-world/) tutorial covers hashes from the
start.

### Inheritance

- `class Rectangle < Shape` inherits Shape's methods.
- A subclass overrides a method by defining it again.
- `super(args)` calls the parent version; `Square#initialize` calls
  `super(side, side)`.

### Modules are Ruby's interfaces

Ruby has no `interface` keyword. It has three substitutes:

1. **Duck typing.** Any object with the right methods can be used; nothing is
   declared in advance.
2. **Modules.** `include SomeModule` mixes its methods into the class.
   `include Comparable` plus a `<=>` method is the classic contract: Ruby then
   defines `<`, `>`, `==`, `between?`, and `sort` for you. `Enumerable` works the
   same way with `each`.
3. **Abstract methods.** A base method that raises `NotImplementedError`
   documents a method every subclass must supply. `Shape#area` is the example.

Run the tests:

```
make test-classes
```

## What it covers

- Defining classes and instantiating them with `new`
- `initialize` and instance variables
- `attr_reader`, `attr_writer`, and `attr_accessor`
- `public`, `protected`, and `private`, and the difference between the last two
- Class methods (`def self.`) and class variables (`@@`)
- Inheritance, overriding, and `super`
- Mixins with `module` and `include`
- Ruby's interface substitutes: duck typing, modules, and abstract methods
- The `==`, `<=>`, and `to_s` methods
