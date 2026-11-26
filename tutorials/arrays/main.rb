#!/usr/bin/env ruby

# Exercise functions for the arrays tutorial. Each raises NotImplementedError
# until you implement it.

# sorted returns nums in ascending order: sorted([3, 1, 2]) is [1, 2, 3].
def sorted(nums)
  raise NotImplementedError
end

# sorted_desc returns nums in descending order, using a block that compares
# with <=>.
def sorted_desc(nums)
  raise NotImplementedError
end

# by_length returns the words ordered from shortest to longest.
def by_length(words)
  raise NotImplementedError
end

# doubled returns each number multiplied by two.
def doubled(nums)
  raise NotImplementedError
end

# evens returns only the even numbers.
def evens(nums)
  raise NotImplementedError
end

# frequencies counts how often each word appears:
# frequencies(["a", "b", "a"]) is {"a" => 2, "b" => 1}.
def frequencies(words)
  raise NotImplementedError
end

if __FILE__ == $PROGRAM_NAME
  nums = [3, 1, 2]
  puts sorted(nums).inspect
  puts sorted_desc(nums).inspect
  puts by_length(%w[ccc a bb]).inspect
  puts doubled(nums).inspect
  puts evens([1, 2, 3, 4]).inspect
  puts frequencies(%w[a b a]).inspect
end
