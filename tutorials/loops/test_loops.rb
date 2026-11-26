require "minitest/autorun"
require_relative "main"

class LoopsTest < Minitest::Test
  def test_count_up
    assert_equal [1, 2, 3, 4, 5], count_up(5)
  end

  def test_countdown
    assert_equal [5, 4, 3, 2, 1], countdown(5)
  end

  def test_sum_to
    assert_equal 15, sum_to(5)
    assert_equal 0, sum_to(0)
  end

  def test_evens_up_to
    assert_equal [2, 4, 6], evens_up_to(6)
  end

  def test_repeat
    assert_equal %w[hi hi hi], repeat("hi", 3)
    assert_equal [], repeat("hi", 0)
  end

  def test_fizzbuzz
    expected = %w[1 2 Fizz 4 Buzz]
    assert_equal expected, fizzbuzz(5)
  end

  def test_fizzbuzz_fifteen
    assert_equal "FizzBuzz", fizzbuzz(15).last
  end
end
