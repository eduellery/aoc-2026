local day = require("day01")

describe("day 01", function()
  local sample = example(01)
  it("part1", function() assert.are.equal(186276, day.part1(sample)) end)
  pending("part2")
end)
