# frozen_string_literal: true

module Advent2026
  # Advent of Code 2026, Day 1.
  class Day01
    def part1(input)
      frequencies = input.lines.map(&:strip).reject(&:empty?).map { |line| Integer(line, 10) }.tally
      top_ids = frequencies.sort_by { |id, count| [-count, id] }.first(3).map(&:first)

      raise ArgumentError, 'Input must contain at least three distinct IDs' if top_ids.length < 3

      top_ids.reduce(:*)
    end

    def part2(input)
      frequencies = input.lines.map(&:strip).reject(&:empty?).map { |line| Integer(line, 10) }.tally
      least_common_ids = frequencies.sort_by { |id, count| [count, id] }.first(3).map(&:first)

      raise ArgumentError, 'Input must contain at least three distinct IDs' if least_common_ids.length < 3

      least_common_ids.reduce(:*)
    end
  end
end
