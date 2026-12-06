# Advent of Code

Ruby solutions for Advent of Code. The existing 2022 solutions are preserved, and 2026 is the active year.

## Setup

```sh
rbenv install 4.0.10
rbenv local 4.0.10
bundle install
```

## Create a day

```sh
make new-day YEAR=2026 DAY=1
```

This creates:

- `advent/2026/day01/README.md`
- `advent/2026/day01/runner.rb`
- `advent/2026/day01/runner_spec.rb`
- `advent/2026/day01/data/input.txt`
- `advent/2026/day01/data/sample.txt`

Add your puzzle input to `data/input.txt`, then implement `part1` and `part2`.

## Run solutions

```sh
make run
make run YEAR=2022
make run YEAR=2026 DAY=1
make run YEAR=2026 DAY=1 INPUT=advent/2026/day01/data/sample.txt
```

With no options, `make run` executes every day with a runner, ordered by year and day. Supplying only `YEAR` runs every available day in that year. Supplying both `YEAR` and `DAY` runs one day; `DAY` alone defaults to 2026. A run continues after a failed or unimplemented puzzle, then exits with a failure status if any day failed.

## Test and lint

```sh
make spec
make cop
```