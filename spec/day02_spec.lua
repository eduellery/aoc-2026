local day = require("day02")

local function check(part, cases)
  for _, case in ipairs(cases) do
    local colours, expected = case[1], case[2]
    it(("%s - %s"):format(part, colours), function()
      assert.are.equal(expected, day[part](colours))
    end)
  end
end

describe("day 02", function()
  check("part1", { { "obbvb", 16 }, { "roygbv", 11 }, { "vbgyor", 30 }, { "vvvvvv", 35 } })
  check("part2", { { "rybryb", 32 }, { "vrvbvg", 33 }, { "groovyyoyo", 55 }, { "roygbvroygbvroygbv", 103 } })

  it("rejects an unknown colour", function()
    assert.has_error(function() day.part1("rx") end, "unknown colour: x")
  end)
end)
