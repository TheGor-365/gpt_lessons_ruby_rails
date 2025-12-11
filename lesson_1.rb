# bad

ten = (1..10).to_a
tens_even = []
ten.length.times do |i|
  tens_even << ten[i] if ten[i].even?
end

puts tens_even.inspect

# good
tens_even = ten.select { |n| n.even? }
puts tens_even.inspect


puts tens_even.inspect


# normal
user = {name: 'Nick', age: 30, city: 'New York'}
puts "Меня зовут #{user[:name]}, мне #{user[:age]} лет, я живу в #{user[:city]}"


# bad
def greet(name)
  "Hello, " + "#{name}!"
end

# good
def greet(name)
  "Hello, #{name}!"
end

# good
words = ["ruby", "rails", "dev"]
word_up = []
words.collect { |word| word_up << word.upcase }
puts word_up
