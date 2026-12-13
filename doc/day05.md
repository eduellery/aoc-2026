# Lua patterns instead of regular expressions

Another thing that recurs in AoC is the use of regular expressions to determine operations, extract values and so on. As I don't use them very often beyond the basics, I always have to look up how to write certain expressions and how to use them in specific languages and libraries to match values, create capture groups, substitute text and so on.

Today's [puzzle](https://adventofcode.com/2026/day/5) required heavy use of pattern matching, and it quickly became clear that Lua does something different from other languages. Why is that?

From the first edition of [Programming in Lua](https://www.lua.org/pil/20.1.html), written for Lua 5.0:

> Unlike several other scripting languages, Lua does not use POSIX regular expressions (regexp) for pattern matching. The main reason for this is size: A typical implementation of POSIX regexp takes more than 4,000 lines of code. This is bigger than all Lua standard libraries together. In comparison, the implementation of pattern matching in Lua has less than 500 lines. Of course, the pattern matching in Lua cannot do all that a full POSIX implementation does. Nevertheless, pattern matching in Lua is a powerful tool and includes some features that are difficult to match with standard POSIX implementations.

That makes me ashamed of some of my long implementations. Nevertheless, this is another interesting take on how Lua handles things. Doing what it does, which seems perfectly functional, in fewer than 500 lines is quite amazing.

Keep in mind that the book targets Lua 5.0. By my count, the whole pattern-matching section of `lstrlib.c` in Lua 5.5 (including `find`, `gmatch` and `gsub`) is about 640 lines with comments and blank lines, so the figure no longer holds literally, but the implementation is still very small.

Here is how some of the expressions in `src/day05.lua` would look in "regular regular expressions" (JavaScript syntax):

| Purpose | Lua pattern | Regular expression |
|---|---|---|
| Extract the label of each `[button]` | `%[(.-)%]` (with `gmatch`) | `\[(.*?)\]` (global flag) |
| The label is a number | `^%d+$` | `^\d+$` |
| Multiplication button, capture the factor | `^%*(%d+)$` | `^\*(\d+)$` |
| Division button, capture the divisor | `^/(%d+)$` | `^\/(\d+)$` (the slash needs escaping only inside a JavaScript regex literal) |
| Replace button, capture both numbers | `^(%d+)%->(%d+)$` | `^(\d+)->(\d+)$` |
| Remove leading zeros, keeping the last one (with `gsub`, replacement `%1`) | `^0+(%d)` | `^0+(\d)` (replacement `$1`, or `\1` in Python) |

The differences that show up in the table:

- The escape character is `%` instead of `\`, and the character classes follow it: `%d` instead of `\d`.
- The lazy quantifier is `-` instead of `*?`. As `-` is a quantifier in Lua patterns, a literal hyphen must be written `%-`, while in a regular expression `->` needs no escaping.
- The replacement string refers to captures with `%1` instead of `$1` or `\1`.
