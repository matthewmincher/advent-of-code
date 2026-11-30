#!/usr/bin/env bash
# Scaffolds a day: source file, test file, empty input file, and registry entry.
# Usage: ./new-day.sh 3          (current year)
#        ./new-day.sh 2022 1
set -euo pipefail
cd "$(dirname "$0")"

current_year=2026
case $# in
  1) year=$current_year; day=$1 ;;
  2) year=$1; day=$2 ;;
  *) echo "Usage: ./new-day.sh [year] <day>" >&2; exit 1 ;;
esac
if [[ ! $year =~ ^20[0-9]{2}$ || ! $day =~ ^[0-9]+$ ]]; then
  echo "Usage: ./new-day.sh [year] <day>" >&2
  exit 1
fi

n=$((10#$day))
dd=$(printf "%02d" "$n")
src_dir="Sources/Solutions/$year"
test_dir="Tests/SolutionsTests/$year"
src="$src_dir/Year$year+Day$dd.swift"
test="$test_dir/Year$year+Day${dd}Tests.swift"
input="Inputs/$year/day$dd.txt"

if [[ -e $src ]]; then
  echo "$src already exists" >&2
  exit 1
fi

mkdir -p "$src_dir" "$test_dir" "Inputs/$year"

# First day of a year: create the namespace that keeps Year2022.Day01 and Year2026.Day01 apart.
if [[ ! -e $src_dir/Year$year.swift ]]; then
  printf 'enum Year%s {}\n' "$year" > "$src_dir/Year$year.swift"
fi

sed -e "s/{{YEAR}}/$year/g" -e "s/{{DAY}}/$dd/g" Templates/Day.swift.template > "$src"
sed -e "s/{{YEAR}}/$year/g" -e "s/{{DAY}}/$dd/g" Templates/DayTests.swift.template > "$test"
touch "$input"

perl -i -pe "s|^(\s*)// new-day: insert above this line|\${1}case ($year, $n): Year$year.Day$dd.self\n\${1}// new-day: insert above this line|" Sources/Solutions/Puzzles.swift

echo "Created $src"
echo "Created $test"
echo "Paste your input into $input"
echo "Puzzle: https://adventofcode.com/$year/day/$n"
