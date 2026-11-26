#!/usr/bin/env ruby

# InvalidScoreError is raised when a score is not a number.
class InvalidScoreError < StandardError; end

# Exercise functions for the errors tutorial.

# safe_divide returns a divided by b.
# When b is zero it raises ArgumentError with message "cannot divide by zero"
def safe_divide(a, b)
  raise NotImplementedError
end

# parse_score turns text into an Integer. When text is not a number it raises
# InvalidScoreError with the message "invalid score: <text>".
def parse_score(text)
  raise NotImplementedError
end

# first_negative returns the first negative number in numbers.
# When none is negative it raises ArgumentError with message "no negative numbers".
def first_negative(numbers)
  raise NotImplementedError
end

# describe returns "ClassName: message" for an exception, for example
# "ArgumentError: boom".
def describe(error)
  raise NotImplementedError
end

if __FILE__ == $PROGRAM_NAME
  puts safe_divide(10, 5)
  puts parse_score("95")
  puts first_negative([2, -3, 4])
  puts describe(ArgumentError.new("boom"))
end
