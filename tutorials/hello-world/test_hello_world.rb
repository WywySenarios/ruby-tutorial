require "minitest/autorun"
require_relative "main"

class HelloWorldTest < Minitest::Test
  def test_greeting
    assert_equal "Hello, World!", greeting
  end

  def test_ready
    assert_equal true, ready?
  end

  def test_count
    assert_equal 42, count
  end

  def test_pi
    assert_in_delta 3.14159, pi, 0.00001
  end

  def test_half
    assert_equal 2.5, half(5)
    assert_equal 2.0, half(4)
  end

  def test_nothing
    assert_nil nothing
  end

  def test_color
    assert_equal :blue, color
  end

  def test_names
    assert_equal ["Ada", "Alan"], names
  end

  def test_scores
    expected = { "alice" => 90, "bob" => 85 }
    assert_equal expected, scores
  end

  def test_countdown
    expected = (1..3)
    assert_equal expected, countdown
  end

  def test_ada
    assert_equal Person.new("Ada", 36), ada
  end
end
