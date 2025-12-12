# bad

def sign_label(number)
  if number > 0
    'positive'
  elsif number < 0
    'negative'
  else
    'zero'
  end
end

puts sign_label(10)
puts sign_label(0)
puts sign_label(-45)


# good

def sign_label(number)
  return 'zero' if number.zero?
  return 'positive' if number.positive?
  'negative'
end

puts sign_label(1)
puts sign_label(0)
puts sign_label(-5)
puts



# bad

trash_numbers = [23, 12, 1, 77, 4]

def even_numbers(numbers)
  even_numbers = []
  numbers.select {|num| even_numbers << num if num.even?}
end


p even_numbers(trash_numbers)


# good

def even_numbers(numbers)
  numbers.select(&:even?)
end

p even_numbers(trash_numbers)


def even_numbers(numbers)
  numbers.select(&:even?)
end

p even_numbers(trash_numbers)




def normalized_evens(numbers)
  # numbers.select(&:even?).uniq.compact.sort
end

p normalized_evens([nil, 2, 4, 4, -2, 0, 8])



def normalized_evens(numbers)
  numbers.compact.uniq.select {|n| n.even? && n > 0}.sort
end

p normalized_evens([nil, 2, 4, 4, -2, 0, 8])
