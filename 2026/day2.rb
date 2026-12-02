#!/usr/bin/env ruby

# waypoints
SEQ = 'roygbv'.freeze
TRIP = SEQ.size # = 6
input = File.read('day2_input.txt').strip

def distance_points(from, to)
  from_index = SEQ.index(from) + 1
  to_index = SEQ.index(to) + 1

  # roygbv
  #   S F    S=3 F=5   F-S=2
  #  F   S   S=6 F=2   F+6-S=2
  #   F S    S=5 F=3   F+6-S=4

  distance = (from_index > to_index ? to_index + TRIP : to_index) - from_index
  distance = TRIP if distance.zero?

  # puts "#{from}->#{to} #{distance}"
  distance
end

def distance(program)
  distance = 0
  point_a = 'r' # from_index always from R
  steps = program.size
  steps.times.each do |index|
    point_b = program[index]
    distance += distance_points(point_a, point_b)
    point_a = point_b
  end
  distance
end

def rearrange(program)
  # sort by same order in seq to have worst trip
  seq_inv = '165432'
  program.tr(SEQ, seq_inv).chars.sort.join.tr(seq_inv, SEQ)
end

def print_distance(program)
  puts("#{program} (#{distance(program)})")
end

def print_rearrange(program)
  program_long = rearrange(program)
  puts("#{program} (#{distance(program)}) -> #{program_long} (#{distance(program_long)})")
end

puts '# DAY2_1 TESTS'
print_distance('roygbv')
print_distance('vbgyor')
print_distance('vvvvvv')

puts '# DAY2_1 SOLUTION'
puts(distance(input))

puts '---'

puts '# DAY2_2 TESTS'
print_rearrange('rybryb')
print_rearrange('vrvbvg')
print_rearrange('groovyyoyo')
print_rearrange('roygbvroygbvroygbv')

puts '# DAY2_2 SOLUTION'
puts(distance(rearrange(input)))
