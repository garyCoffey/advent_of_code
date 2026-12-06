#!/usr/bin/env ruby
# frozen_string_literal: true

require 'fileutils'

if ARGV.length != 2
  warn 'Usage: ruby bin/new_day.rb YEAR DAY'
  exit 1
end

year = Integer(ARGV[0], 10)
day = Integer(ARGV[1], 10)

unless year.positive?
  warn 'Year must be positive.'
  exit 1
end

unless day.between?(1, 25)
  warn 'Day must be between 1 and 25.'
  exit 1
end

day_directory = format('day%02d', day)
day_class = "Day#{format('%02d', day)}"
target = File.join(__dir__, '..', 'advent', year.to_s, day_directory)

if Dir.exist?(target)
  warn "Day already exists: #{target}"
  exit 1
end

FileUtils.mkdir_p(File.join(target, 'data'))

File.write(File.join(target, 'README.md'), <<~MARKDOWN)
  # Advent of Code #{year} - Day #{day}

  ## Puzzle

  Add the puzzle description or a link here.

  ## Run

  ```sh
  make run YEAR=#{year} DAY=#{day}
  make run YEAR=#{year} DAY=#{day} INPUT=advent/#{year}/#{day_directory}/data/sample.txt
  ```
MARKDOWN

File.write(File.join(target, 'runner.rb'), <<~RUBY)
  # frozen_string_literal: true

  module Advent#{year}
    # Advent of Code #{year}, Day #{day}.
    class #{day_class}
      def part1(_input)
        raise NotImplementedError, 'Part 1 is not implemented yet'
      end

      def part2(_input)
        raise NotImplementedError, 'Part 2 is not implemented yet'
      end
    end
  end
RUBY

File.write(File.join(target, 'runner_spec.rb'), <<~RUBY)
  # frozen_string_literal: true

  require_relative 'runner'

  RSpec.describe Advent#{year}::#{day_class} do
    subject(:solver) { described_class.new }

    it 'raises explicitly until part 1 is implemented' do
      expect { solver.part1('') }.to raise_error(NotImplementedError)
    end

    it 'raises explicitly until part 2 is implemented' do
      expect { solver.part2('') }.to raise_error(NotImplementedError)
    end
  end
RUBY

File.write(File.join(target, 'data', 'input.txt'), '')
File.write(File.join(target, 'data', 'sample.txt'), '')

puts "Created #{target}"
