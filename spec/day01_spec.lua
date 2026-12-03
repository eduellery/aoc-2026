local day = require("day01")

describe("day 01", function()
  local sample = example(01)
  it("part1", function() assert.are.equal(186276, day.part1(sample)) end)
  it("part2", function() assert.are.equal(193050, day.part2(sample)) end)
end)
