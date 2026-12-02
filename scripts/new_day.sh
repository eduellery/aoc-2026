#!/usr/bin/env bash
# usage: scripts/new_day.sh 2024 3
set -euo pipefail
year=$1; day=$(printf "%02d" "$2")

mkdir -p "src/y$year" "spec/y$year" "examples/$year" "inputs/$year"

[ -e "src/y$year/day$day.lua" ] || cat > "src/y$year/day$day.lua" <<EOF
local M = {}

function M.part1(raw)
end

function M.part2(raw)
end

return M
EOF

[ -e "spec/y$year/day${day}_spec.lua" ] || cat > "spec/y$year/day${day}_spec.lua" <<EOF
local day = require("y$year.day$day")

describe("$year day $day", function()
  pending("part1")
  pending("part2")
end)
EOF
