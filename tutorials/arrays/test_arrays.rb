require "minitest/autorun"
require_relative "main"

class ArraysTest < Minitest::Test
  def test_sorted
    assert_equal [1, 2, 3], sorted([3, 1, 2])
  end

  def test_sorted_desc
    assert_equal [3, 2, 1], sorted_desc([3, 1, 2])
  end

  def test_by_length
    assert_equal %w[a bb ccc], by_length(%w[ccc a bb])
  end

  def test_doubled
    assert_equal [2, 4, 6], doubled([1, 2, 3])
  end

  def test_evens
    assert_equal [2, 4], evens([1, 2, 3, 4])
  end

  def test_frequencies
    expected = { "a" => 2, "b" => 1 }
    assert_equal expected, frequencies(%w[a b a])
  end
end
