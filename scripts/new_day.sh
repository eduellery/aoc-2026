#!/usr/bin/env bash
# usage: scripts/new_day.sh 3
set -euo pipefail
day=$(printf "%02d" "$1")

[ -e "src/day$day.lua" ] || cat > "src/day$day.lua" <<EOF
local M = {}

function M.part1(raw)
end

function M.part2(raw)
end

return M
EOF

[ -e "spec/day${day}_spec.lua" ] || cat > "spec/day${day}_spec.lua" <<EOF
local day = require("day$day")

describe("day $day", function()
  pending("part1")
  pending("part2")
end)
EOF
