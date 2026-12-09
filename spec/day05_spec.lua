local day = require("day05")

describe("day 05", function()
  local sample = example(5)
  it("part1", function() assert.are.equal(4268, day.part1(sample)) end)
  it("part2", function() assert.are.equal(35332647, day.part2(sample)) end)
end)
