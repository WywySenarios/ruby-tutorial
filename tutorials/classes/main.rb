#!/usr/bin/env ruby

# Exercise code for the classes tutorial.

# Counter counts up and down from zero. Store the number in @value and expose
# it as value with attr_reader.
class Counter
  def initialize
    raise NotImplementedError
  end

  def increment
    raise NotImplementedError
  end

  def decrement
    raise NotImplementedError
  end
end

# Describable is a mixin. describe returns "<ClassName> <to_s>", so
# Point.new(1, 2).describe is "(1, 2)".
module Describable
  def describe
    raise NotImplementedError
  end
end

# Point is a pair of coordinates. Declare attr_accessor :x, :y to read and
# write them. to_s returns "(<x>, <y>)", so Point.new(1, 2).to_s is "(1, 2)".
class Point
  include Describable

  def initialize(x, y)
    raise NotImplementedError
  end

  def to_s
    raise NotImplementedError
  end

  def ==(other)
    raise NotImplementedError
  end
end

# Account stores an owner and a balance.
# Deposits and withdrawals go through validation, and the balance can only change through those methods.
class Account
  # Expose owner and balance with attr_reader.

  @@count = 0

  # count returns how many accounts have been created.
  def self.count
    raise NotImplementedError
  end

  # from_hash builds an account from a hash with symbol keys: :owner is required and :balance defaults to 0.
  def self.from_hash(attrs)
    raise NotImplementedError
  end

  # initialize stores owner and balance, and increments @@count. balance
  # defaults to 0.
  def initialize(owner, balance = 0)
    raise NotImplementedError
  end

  # deposit adds amount to the balance. Raises
  # ArgumentError("amount must be positive") unless amount is positive.
  def deposit(amount)
    raise NotImplementedError
  end

  # withdraw subtracts amount after the same positivity check. Raises
  # ArgumentError("insufficient funds") when amount is greater than the balance.
  def withdraw(amount)
    raise NotImplementedError
  end

  # richer_than? is true when this account's balance is greater than other's.
  def richer_than?(other)
    raise NotImplementedError
  end

  protected

  # net_worth returns the balance. It is protected: account methods can call it
  # on another account, but code outside the class cannot.
  def net_worth
    raise NotImplementedError
  end

  private

  # ensure_positive raises ArgumentError with message "amount must be positive" unless amount is positive.
  # It is private: it only exists to be called from inside the class, never with an explicit receiver.
  def ensure_positive(amount)
    raise NotImplementedError
  end
end

# Shape is an abstract base class.
class Shape
  def area
    # Do not modify this function.
    # It works as intended already!
    raise NotImplementedError, "#{self.class} must implement #area"
  end

  def describe
    "#{self.class.name} with area #{format("%.2f", area)}"
  end
end

# Rectangle is a Shape with a width and a height. Expose both with attr_reader.
class Rectangle < Shape
  def initialize(width, height)
    raise NotImplementedError
  end

  def area
    raise NotImplementedError
  end
end

# Square is a Rectangle whose sides are equal.
class Square < Rectangle
  def initialize(side)
    raise NotImplementedError
  end
end

# Version is a major.minor pair. Including Comparable and defining #<=> gives it
# <, >, ==, between?, sort, and the rest of the comparison methods for free.
class Version
  include Comparable
  include Describable

  # Expose major and minor with attr_reader.

  def initialize(major, minor)
    raise NotImplementedError
  end

  def <=>(other)
    raise NotImplementedError
  end

  def to_s
    raise NotImplementedError
  end
end

if __FILE__ == $PROGRAM_NAME
  counter = Counter.new
  2.times { counter.increment }
  puts counter.value

  puts Point.new(1, 2).describe

  account = Account.new("Ada", 100)
  account.deposit(50)
  account.withdraw(30)
  puts "#{account.owner}: #{account.balance}"

  puts Square.new(3).describe

  puts([Version.new(1, 10), Version.new(1, 2)].sort.map(&:to_s).inspect)
end
