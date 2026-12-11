# Emulating the ternary operator in Lua

For the first time this year, a pattern that recurs in Advent of Code appeared on [2026, day 3](https://adventofcode.com/2026/day/3): part 1 and part 2 follow the same base algorithm and differ only slightly in how they are computed. Typically, the second part requires an extra operation, or it replaces a fixed number of attempts with an effectively unbounded loop that runs until a stop condition is met. In Lua, "unbounded" usually means a limit such as `math.huge` (positive infinity, as a float) or `math.maxinteger`.

For scenarios like this, I usually use a control variable through a ternary operator, to avoid the boilerplate of an if-else. For example, in JavaScript: `loops = part1 ? 10 : 1_000_000`. Lua has no ternary operator, but there is a clever trick to mimic one with its logical operators.

According to the [Lua manual](https://www.lua.org/manual/5.5/manual.html#3.4.5), the logical operators `and` and `or` do *not* necessarily return a boolean. Instead, they return one of their operands, and they use short-circuit evaluation: the second operand is evaluated only if necessary. When does a short-circuit happen?

- `and` returns its first operand if that value is `false` or `nil`, so the second operand is never evaluated. Otherwise, it returns its second operand.
- `or` returns its first operand if that value is anything other than `false` or `nil`, so the second operand is never evaluated. Otherwise, it returns its second operand.

These rules make it possible to build a simple construct that mimics the ternary operator. Using the same example as before (Lua has no digit separators, so the number is written without underscores):

```lua
loops = (part1 and 10) or 1000000
```

If `part1` is truthy:

1. `part1 and 10` does not short-circuit, because the first operand is truthy. It returns its second operand, `10`.
2. `10 or 1000000` short-circuits, because `10` is truthy. The second operand of `or` is never evaluated.
3. `loops` is `10`.

If `part1` is `false` or `nil`:

1. `part1 and 10` short-circuits and returns its first operand, `false` or `nil`.
2. `false or 1000000` (or `nil or 1000000`) must evaluate its second operand, because the first one is falsy.
3. `loops` is `1000000`.

Because `and` has higher precedence than `or`, the parentheses are redundant. I added them only to make the explanation clearer. The expression can be written as:

```lua
condition and if_true or if_false
```

This is an interesting mechanism, but not necessarily a good one. In my examples, things are under control. However, if the value in the `if_true` position is `false` or `nil`, the whole `and` is falsy, so the `or` returns `if_false` even when the condition is true. That differs from a real ternary operator:

```lua
print((true and nil) or "fallback")   --> fallback (a real ternary would give nil)
```

When the `if_true` value can be falsy, use a regular `if` statement instead.
