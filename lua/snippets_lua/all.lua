local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
  s({ trig = "audiotag", name = "Audio Tag", priority = 1000 }, {
    t({ "<audio controls loop>", "  <source src=\"" }),
    i(1, "your-audio.mp3"),
    t({ "\" type=\"audio/mpeg\" />", "</audio>" }),
  }),
}