require "minitest/autorun"
require_relative "main"

class ErrorsTest < Minitest::Test
  def test_safe_divide
    assert_equal 2, safe_divide(10, 5)
    error = assert_raises(ArgumentError) { safe_divide(1, 0) }
    assert_equal "cannot divide by zero", error.message
  end

  def test_parse_score
    assert_equal 95, parse_score("95")
    error = assert_raises(InvalidScoreError) { parse_score("abc") }
    assert_equal "invalid score: abc", error.message
  end

  def test_first_negative
    assert_equal(-3, first_negative([2, -3, 4]))
    error = assert_raises(ArgumentError) { first_negative([1, 2]) }
    assert_equal "no negative numbers", error.message
  end

  def test_describe
    error = ArgumentError.new("boom")
    assert_equal "ArgumentError: boom", describe(error)
  end
end
