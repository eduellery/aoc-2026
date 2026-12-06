local day = require("day03")

describe("day 03", function()
  local samples = {"a", "b", "c", "d"}
  for _, i in pairs(samples) do
    it("day 03 - part 1 - 1 square - " .. i, function () assert.are.equal(1, day.part1(example_file("03_1_" .. i))) end)
  end
  for _, i in pairs(samples) do
    it("day 03 - part 1 - 2 squares - " .. i, function () assert.are.equal(2, day.part1(example_file("03_2_" .. i))) end)
  end
  it("day 03 - part 1 - 5 squares", function () assert.are.equal(5, day.part1(example_file("03_5"))) end)
  it("day 03 - part 1 - 30 squares", function () assert.are.equal(30, day.part1(example_file("03_full"))) end)
  for _, i in pairs(samples) do
    it("day 03 - part 2 - 1 square - " .. i, function () assert.are.equal(1, day.part2(example_file("03_1r_" .. i))) end)
  end
  it("day 03 - part 2 - 196 squares", function () assert.are.equal(196, day.part2(example_file("03_full_rotated"))) end)
end)
