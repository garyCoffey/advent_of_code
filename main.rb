# frozen_string_literal: true

require 'optparse'

options = { year: 2026, day: 1, input: nil }

OptionParser.new do |parser|
  parser.banner = "Usage: ruby main.rb [options]\n"

  parser.on('-y', '--year YEAR', Integer, 'Advent of Code year (default: 2026)') do |year|
    options[:year] = year
  end

  parser.on('-d', '--day DAY', Integer, 'Day number (default: 1)') do |day|
    options[:day] = day
  end

  parser.on('-i', '--input FILE', 'Input file (default: data/input.txt)') do |input|
    options[:input] = input
  end

  parser.on('-h', '--help', 'Print this help') do
    puts parser
    exit
  end
end.parse!

year = options[:year]
day = options[:day]

unless day.between?(1, 25)
  warn 'Day must be between 1 and 25.'
  exit 1
end

day_directory = format('day%02d', day)
year_directory = File.join(__dir__, 'advent', year.to_s)
runner_path = File.join(year_directory, day_directory, 'runner.rb')

unless File.exist?(runner_path)
  warn "No runner found for #{year} day #{day}: #{runner_path}"
  warn "Create it with: ruby bin/new_day.rb #{year} #{day}"
  exit 1
end

require runner_path

if year == 2022
  legacy_classes = {
    1 => 'Day1',
    2 => 'Day2',
    3 => 'RuckSack',
    4 => 'CleaningSections'
  }
  class_name = legacy_classes[day]

  unless class_name
    warn "No 2022 solution found for day #{day}."
    exit 1
  end

  solver = Object.const_get(class_name).new(input_path: options[:input])
  puts "Advent of Code #{year} - Day #{day}"
  puts solver.result
  exit
end

year_module = Object.const_get("Advent#{year}")
solver = year_module.const_get("Day#{format('%02d', day)}").new
input_path = options[:input] || File.join(year_directory, day_directory, 'data', 'input.txt')

unless File.file?(input_path)
  warn "Input file not found: #{input_path}"
  exit 1
end

input = File.read(input_path)

begin
  puts "Advent of Code #{year} - Day #{day}"
  puts "Part 1: #{solver.part1(input)}"
  puts "Part 2: #{solver.part2(input)}"
rescue NotImplementedError => e
  warn e.message
  exit 2
end
