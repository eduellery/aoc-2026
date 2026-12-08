local day = require("day03")

local variants = { "a", "b", "c", "d" }

local function check(part, name, file, expected)
  it(("%s - %s - %s"):format(part, name, file), function()
    assert.are.equal(expected, day[part](example_file(file)))
  end)
end

describe("day 03", function()
  for _, v in ipairs(variants) do
    check("part1", "1 square", "03_1_" .. v, 1)
    check("part1", "2 squares", "03_2_" .. v, 2)
    check("part2", "1 square", "03_1r_" .. v, 1)
  end
  check("part1", "5 squares", "03_5", 5)
  check("part1", "30 squares", "03_full", 30)
  check("part2", "196 squares", "03_full_rotated", 196)
end)
