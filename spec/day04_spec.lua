local day = require("day04")

describe("day 04", function()
  local sample_part1 = example_file("04_part1")
  local sample_part2 = example_file("04_part2")
  it("part1", function() assert.are.equal(16, day.part1(sample_part1)) end)
  it("part2", function() assert.are.equal(16, day.part2(sample_part2)) end)
end)
