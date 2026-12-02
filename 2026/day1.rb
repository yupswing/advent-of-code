#!/usr/bin/env ruby

input = File.read('day1_input.txt').strip
# all numbers
numbers = input.split.map(&:to_i)
# sorted by occurencies
sorted = numbers.tally.to_a.sort_by(&:last).map(&:first)

puts '# DAY1_1 SOLUTION'
puts sorted.take(3).reduce(1, :*)

puts '# DAY1_2 SOLUTION'
puts sorted.last(3).reduce(1, :*)
