#!/usr/bin/env ruby

# Command hello-world prints a greeting and demonstrates Ruby's basic data
# types. The exercise functions below raise NotImplementedError until you
# implement them.

# Person is a group of named fields.
Person = Struct.new(:name, :age)

# greeting returns the string "Hello, World!".
def greeting
  raise NotImplementedError
end

# ready? returns the boolean true.
def ready?
  raise NotImplementedError
end

# count returns the integer 42.
def count
  raise NotImplementedError
end

# pi returns the float 3.14159.
def pi
  raise NotImplementedError
end

# half returns n divided by 2 as a float. half(5) is 2.5, not the truncated 2
# that integer division would give.
def half(n)
  raise NotImplementedError
end

# nothing returns nil.
def nothing
  raise NotImplementedError
end

# color returns the symbol :blue.
def color
  raise NotImplementedError
end

# names returns the array ["Ada", "Alan"].
def names
  raise NotImplementedError
end

# scores returns the hash {"alice" => 90, "bob" => 85}.
def scores
  raise NotImplementedError
end

# countdown returns the range 1..3.
def countdown
  raise NotImplementedError
end

# ada returns the Person named "Ada", aged 36.
def ada
  raise NotImplementedError
end

# Tip: Ruby has no type annotations; you write the value you want. Use :sym for
# a symbol, [..] for an array, {..} for a hash, and (1..3) for a range.
#
# Run the demo only when this file is executed directly, not when the tests
# require it.
if __FILE__ == $PROGRAM_NAME
  puts greeting
  puts
  puts "=== Basic data types ==="
  puts "string:  #{greeting}"
  puts "bool:    #{ready?}"
  puts "integer: #{count}"
  puts "float:   #{pi}"
  puts "half(5): #{half(5)}"
  puts "nil:     #{nothing.inspect}"
  puts "symbol:  #{color.inspect}"
  puts
  puts "=== Composite data types ==="
  puts "array:   #{names.inspect}"
  puts "hash:    #{scores.inspect}"
  puts "range:   #{countdown.inspect}"
  puts "struct:  #{ada.inspect}"
end
