require "minitest/autorun"
require_relative "main"

class StringsTest < Minitest::Test
  def test_join
    assert_equal "ruby is fun", join(%w[ruby is fun], " ")
    assert_equal "a-b-c", join(%w[a b c], "-")
  end

  def test_repeat
    assert_equal "hahaha", repeat("ha", 3)
    assert_equal "", repeat("ha", 0)
  end

  def test_list_items
    expected = "- apples\n- bananas"
    assert_equal expected, list_items(%w[apples bananas])
    assert_equal "", list_items([])
  end

  def test_announce
    assert_equal "Alice scored 95", announce("Alice", 95)
  end

  def test_reverse
    assert_equal "olleh", reverse("hello")
    assert_equal "界世", reverse("世界")
  end
end
