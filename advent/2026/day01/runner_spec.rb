# frozen_string_literal: true

require_relative 'runner'

RSpec.describe Advent2026::Day01 do
  subject(:solver) { described_class.new }

  let(:sample_input) { File.read(File.join(__dir__, 'data', 'sample.txt')) }

  describe '#part1' do
    it 'multiplies the three most common IDs in the sample' do
      expect(solver.part1(sample_input)).to eq(186_276)
    end

    it 'uses ascending IDs to break frequency ties' do
      input = "10\n10\n20\n20\n30\n40\n"

      expect(solver.part1(input)).to eq(6_000)
    end

    it 'requires at least three distinct IDs' do
      expect { solver.part1("10\n10\n20\n") }
        .to raise_error(ArgumentError, 'Input must contain at least three distinct IDs')
    end
  end

  describe '#part2' do
    it 'multiplies the three least common IDs in the sample' do
      expect(solver.part2(sample_input)).to eq(193_050)
    end

    it 'uses ascending IDs to break frequency ties' do
      input = "10\n10\n20\n20\n30\n40\n"

      expect(solver.part2(input)).to eq(12_000)
    end

    it 'requires at least three distinct IDs' do
      expect { solver.part2("10\n10\n20\n") }
        .to raise_error(ArgumentError, 'Input must contain at least three distinct IDs')
    end
  end
end
