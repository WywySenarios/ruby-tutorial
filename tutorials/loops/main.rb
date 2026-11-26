#!/usr/bin/env ruby

# Exercise functions for the loops tutorial. Each raises NotImplementedError
# until you implement it.

# count_up returns [1, 2, ..., n].
def count_up(n)
  raise NotImplementedError
end

# countdown returns [n, n - 1, ..., 1].
def countdown(n)
  raise NotImplementedError
end

# sum_to returns 1 + 2 + ... + n, using a while loop.
def sum_to(n)
  raise NotImplementedError
end

# evens_up_to returns the even numbers from 2 through n.
def evens_up_to(n)
  raise NotImplementedError
end

# repeat returns an array holding word repeated times:
# repeat("hi", 3) is ["hi", "hi", "hi"].
def repeat(word, times)
  raise NotImplementedError
end

# fizzbuzz returns the classic sequence for 1..n: multiples of three become
# "Fizz", multiples of five become "Buzz", and multiples of both become
# "FizzBuzz". Other numbers become their string form.
def fizzbuzz(n)
  raise NotImplementedError
end

if __FILE__ == $PROGRAM_NAME
  puts count_up(5).inspect
  puts countdown(5).inspect
  puts sum_to(5)
  puts evens_up_to(6).inspect
  puts repeat("hi", 3).inspect
  puts fizzbuzz(15).inspect
end
