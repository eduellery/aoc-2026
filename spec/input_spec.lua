local input = require("lib.input")

local function collect(iter)
  local out = {}
  for v in iter do out[#out + 1] = v end
  return out
end

describe("lib.input", function()
  it("split_line skips blank lines and handles \\r\\n", function()
    assert.are.same({ "abc", "asd" }, collect(input.split_line("abc\r\n\r\nasd\n")))
  end)

  it("chars drops the trailing newline but keeps spaces", function()
    assert.are.same({ "a", " ", "b", " " }, collect(input.chars("a b \n")))
  end)

  it("grid builds rows of chars", function()
    assert.are.same({ { "a", "b" }, { "c", "d" } }, input.grid("ab\ncd\n"))
  end)
end)
