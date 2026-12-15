local day = require("day06")

describe("day 06", function()
  local sample = example(6)
  it("part1", function() assert.are.equal(6, day.part1(sample)) end)

  it("part1 reads multi-digit nodes", function()
    assert.are.equal(20, day.part1("10-20\n20-30\n"))
  end)

  it("part1 counts one step for neighbours that touch each other", function()
    assert.are.equal(3, day.part1("1-2,3\n2-3\n3-4\n"))
  end)

  it("part1 rejects a disconnected graph", function()
    assert.has_error(function() day.part1("1-2\n3-4\n") end, "graph is not connected")
  end)

  it("part2", function() assert.are.same("12,22", day.part2(sample)) end)
end)
