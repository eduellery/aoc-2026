local M = {}

local START = "0"   -- the calculator display before any button is pressed

-- Displays are kept as digit strings, so "09" must collapse to "9".
local function strip_leading_zeros(display)
  return (display:gsub("^0+(%d)", "%1"))
end

-- Turns a button label into a function: current display -> new display.
local function parse_button(label)

  -- append number (can overflow)
  if label:match("^%d+$") then
    return function(display)
      local result = strip_leading_zeros(display .. label)
      return string.len(result) > 4 and display or result
    end
  end

  -- mult (can overflow)
  local factor = label:match("^%*(%d+)$")
  if factor then
    return function(display)
      local result = tostring(tonumber(display) * tonumber(factor))
      return string.len(result) > 4 and display or result
    end
  end

  -- div
  local divisor = label:match("^/(%d+)$")
  if divisor then
    return function(display) return tostring(tonumber(display) // tonumber(divisor)) end
  end

  -- octal (can overflow)
  if label == "oct" then
    return function(display)
      local result = string.format("%o", tonumber(display))
      return string.len(result) > 4 and display or result
    end
  end

  if label == "bksp" then
    return function(display)
      local shorter = display:sub(1, -2)
      return shorter == "" and "0" or shorter
    end
  end

  local from, to = label:match("^(%d+)%->(%d+)$")
  if from then
    return function(display) return strip_leading_zeros((display:gsub(from, to))) end
  end

  error("unknown button: " .. label)
end

local function parse_buttons(raw)
  local buttons = {}
  for label in raw:gmatch("%[(.-)%]") do
    buttons[#buttons + 1] = parse_button(label)
  end
  return buttons
end

-- Every display reachable within PRESSES presses (breadth-first, so each display is expanded once).
local function reachable(buttons, presses)
  local seen = { [START] = true }
  local current = { START }
  for _ = 1, presses do
    local next = {}
    for _, display in ipairs(current) do
      for _, press in ipairs(buttons) do
        local result = press(display)
        if not seen[result] then
          seen[result] = true
          next[#next + 1] = result
        end
      end
    end
    if #next == 0 then break end
    current = next
  end
  return seen
end

function M.part1(raw)
  local sum = 0
  for display in pairs(reachable(parse_buttons(raw), 3)) do
    sum = sum + tonumber(display)
  end
  return sum
end

function M.part2(raw)
  local sum = 0
  for display in pairs(reachable(parse_buttons(raw), math.huge)) do
    sum = sum + tonumber(display)
  end
  return sum
end

return M
