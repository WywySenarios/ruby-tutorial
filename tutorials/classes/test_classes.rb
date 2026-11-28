require "minitest/autorun"
require_relative "main"

class ClassesTest < Minitest::Test
  def test_counter_starts_at_zero
    assert_equal 0, Counter.new.value
  end

  def test_counter_increments_and_decrements
    counter = Counter.new
    counter.increment
    counter.increment
    assert_equal 2, counter.value
    counter.decrement
    assert_equal 1, counter.value
  end

  def test_point_accessors
    point = Point.new(1, 2)
    assert_equal 1, point.x
    point.x = 3
    assert_equal 3, point.x
    assert_equal "(3, 2)", point.to_s
  end

  def test_point_equality
    assert_equal Point.new(1, 2), Point.new(1, 2)
    refute_equal Point.new(1, 2), Point.new(2, 1)
  end

  def test_describable_mixin
    assert_equal "Point (1, 2)", Point.new(1, 2).describe
    assert_equal "Version 1.2", Version.new(1, 2).describe
  end

  def test_account_deposit_and_withdraw
    account = Account.new("Ada", 100)
    account.deposit(50)
    account.withdraw(30)
    assert_equal 120, account.balance
    assert_equal "Ada", account.owner
  end

  def test_account_rejects_bad_amounts
    account = Account.new("Ada", 100)
    error = assert_raises(ArgumentError) { account.deposit(-1) }
    assert_equal "amount must be positive", error.message
    error = assert_raises(ArgumentError) { account.withdraw(101) }
    assert_equal "insufficient funds", error.message
  end

  def test_account_private_helper
    account = Account.new("Ada", 100)
    assert_raises(NoMethodError) { account.ensure_positive(1) }
    assert_silent { account.send(:ensure_positive, 1) }
  end

  def test_account_protected_comparison
    rich = Account.new("Ada", 100)
    poor = Account.new("Bob", 50)
    assert rich.richer_than?(poor)
    refute poor.richer_than?(rich)
    assert_raises(NoMethodError) { rich.net_worth }
  end

  def test_account_class_methods
    before = Account.count
    Account.new("Ada")
    Account.from_hash({ owner: "Bob", balance: 10 })
    assert_equal before + 2, Account.count

    account = Account.from_hash({ owner: "Cid" })
    assert_equal "Cid", account.owner
    assert_equal 0, account.balance
  end

  def test_shape_contract
    error = assert_raises(NotImplementedError) { Shape.new.area }
    assert_match(/must implement #area/, error.message)
  end

  def test_rectangle_and_square
    rectangle = Rectangle.new(4, 3)
    assert_equal 12, rectangle.area
    assert_equal 4, rectangle.width
    assert_equal "Rectangle with area 12.00", rectangle.describe

    square = Square.new(3)
    assert_equal 9, square.area
    assert_equal 3, square.width
    assert_equal "Square with area 9.00", square.describe
  end

  def test_version_comparable
    assert_equal(-1, Version.new(1, 2) <=> Version.new(2, 0))
    assert Version.new(1, 2) < Version.new(2, 0)
    assert Version.new(2, 0) > Version.new(1, 10)
    assert_equal Version.new(1, 2), Version.new(1, 2)
    assert Version.new(1, 5).between?(Version.new(1, 0), Version.new(2, 0))

    sorted = [Version.new(2, 0), Version.new(1, 10), Version.new(1, 2)].sort
    assert_equal ["1.2", "1.10", "2.0"], sorted.map(&:to_s)
  end
end
