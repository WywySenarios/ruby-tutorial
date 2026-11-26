#!/usr/bin/env ruby

# Exercise functions for the strings tutorial. Each raises NotImplementedError
# until you implement it.

# join returns the words joined by sep. join(["ruby", "is", "fun"], " ") is
# "ruby is fun".
def join(words, sep)
  raise NotImplementedError
end

# repeat returns word repeated times. repeat("ha", 3) is "hahaha".
def repeat(word, times)
  raise NotImplementedError
end

# list_items formats items as a bullet list, one "- " item per line with no
# trailing newline. list_items(["apples", "bananas"]) is
# "- apples\n- bananas".
def list_items(items)
  raise NotImplementedError
end

# announce formats a sentence: announce("Alice", 95) is "Alice scored 95".
def announce(name, score)
  raise NotImplementedError
end

# reverse returns s reversed, keeping multi-byte characters intact.
# reverse("世界") is "界世".
def reverse(s)
  raise NotImplementedError
end

if __FILE__ == $PROGRAM_NAME
  puts join(["ruby", "is", "fun"], " ")
  puts repeat("ha", 3)
  puts list_items(["apples", "bananas"])
  puts announce("Alice", 95)
  puts reverse("世界")
end
