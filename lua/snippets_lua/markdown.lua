local ls = require("luasnip")
local s = ls.snippet
local c = ls.choice_node
local t = ls.text_node
local i = ls.insert_node


local function restore_cursor_choice(pos, choices, opts)
    opts = opts or {}
    opts.restore_cursor = true
    return c(pos, choices, opts)
end

-- return {
ls.add_snippets("markdown", {
  s("md1", {
        t({ "😌 Calm" }),
  }),
  
  s("md2", {
      t("😵 Busy"),
  }),

  s("md3", {
      t("😠 Irritated"),
   }),
  s("TESTCHOICE", {
    c(1, {
      t({"🟢 Option 1"}),
      t({"🔵 Option 2"}),
      t({"🟣 Option 3"}),
    }),
    t({""}), -- ←ジャンプ用のダミー行（カーソルの逃げ先）
  }),
-- idc if stylua doesn't like my code looking like this it's neat to me 
s({ trig = "qw", name = "inline code", dscr = "inline code, ft escape" },
    fmt([[
    \mintinline{<>}<>
    ]], { i(1, "text"), c(2, { sn(nil, { t("{"), i(1), t("}") }), sn(nil, { t("|"), i(1), t("|") }) }) },
    { delimiters = "<>" }
    )),
    s({trig=";I",snippetType="autosnippet",desc="integral with infinite or inserted limits",wordTrig=false},
    fmta([[
        <>
        ]],
        {
        c(1,{
            t("\\int_{-\\infty}^\\infty"),
            sn(nil,fmta([[ \int_{<>}^{<>} ]],{i(1),i(2)})),
            })
        }
    )
   ),
  } 
)

--[[
local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local c = ls.choice_node
--local trigger = "ABC"

ls.add_snippets("markdown", {
  s("ABC", {
    c(1, {
    t({"- x1", "- x2", "- x3"}),
    t({"1. x1", "2. x2", "3. x3"}),
    t({"✓ x1", "✓ x2", "✓ x3"}),
    }),
  }),
})
]]

--[[
local ls = require("luasnip")
local s = ls.snippet
local c = ls.choice_node
local t = ls.text_node
local i = ls.insert_node
]]
--[[
ls.add_snippets("markdown", {
  s("TESTCHOICE", {
    c(1, {
      t({"🟢 Option 1"}),
      t({"🔵 Option 2"}),
      t({"🟣 Option 3"}),
    }),
    t({""}), -- ←ジャンプ用のダミー行（カーソルの逃げ先）
  }),
})
]]
--[[
ls.add_snippets("markdown", {
  s("TESTCHOICE", {
    c(1, {
      i(1,"🟢 Option 1"),
      i(2,"🔵 Option 2"),
      i(3,"🟣 Option 3"),
    }),
  }),
})
]]
--[[
ls.add_snippets("markdown", {
  s("CHOICE_WRAP", {
--  t({"選択肢を切り替えてください:"}),
    i(1,""),
    c(2, {
      t({"🟢 Option 1"}),
      t({"🔵 Option 2"}),
      t({"🟣 Option 3"}),
    }),
    i(3, ""), -- 後続ジャンプ用ノード
  }),
})
]]

--[[
ls.add_snippets("markdown", {
  s("CHOICE_OK", {
    c(1, {
      sn(nil, { i(1, "🟢 Option 1") }),
      sn(nil, { i(1, "🔵 Option 2") }),
      sn(nil, { i(1, "🟣 Option 3") }),
    }),
  }),
})
]]