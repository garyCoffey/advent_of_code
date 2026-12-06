#!/usr/bin/env ruby
# frozen_string_literal: true

require 'rbconfig'

if ARGV.length > 1
  warn 'Usage: ruby bin/run_days.rb [YEAR]'
  exit 1
end

year_filter = ARGV.first
if year_filter && !year_filter.match?(/\A\d+\z/)
  warn 'Year must be a positive integer.'
  exit 1
end

year_filter = year_filter&.to_i
if year_filter && !year_filter.positive?
  warn 'Year must be a positive integer.'
  exit 1
end

advent_directory = File.expand_path('../advent', __dir__)
year_pattern = year_filter ? year_filter.to_s : '*'
runner_paths = Dir.glob(File.join(advent_directory, year_pattern, 'day[0-9][0-9]', 'runner.rb'))
runner_paths.sort_by! do |path|
  year = File.basename(File.dirname(path, 2)).to_i
  day = File.basename(File.dirname(path)).delete_prefix('day').to_i
  [year, day]
end

if runner_paths.empty?
  warn(year_filter ? "No puzzle runners found for #{year_filter}." : 'No puzzle runners found.')
  exit 1
end

failed_days = []

runner_paths.each do |path|
  year = File.basename(File.dirname(path, 2))
  day = File.basename(File.dirname(path)).delete_prefix('day').to_i
  next if system(RbConfig.ruby, File.join(__dir__, '..', 'main.rb'), '--year', year, '--day', day.to_s)

  failed_days << "#{year} day #{day}"
end

unless failed_days.empty?
  warn "Failed: #{failed_days.join(', ')}"
  exit 1
end
