local ls = require("luasnip")
local s = ls.snippet
local i = ls.insert_node
local f = ls.function_node
local fmt = require("luasnip.extras.fmt").fmt

-- ファイル名からクラス名を決定する関数
local function get_classname()
  local filename = vim.fn.expand("%:t:r")
  if filename == "" then
    return "MyClass"
  end
  return filename:gsub("(%a)([%w]*)", function(first, rest)
    return first:upper() .. rest
  end):gsub("_", "")
end

return {
  -- 「mmcls」と入力して展開するスニペット
  s("mmcls", fmt([[
  class {}:
      """{}"""
      def __init__(self):
          {}
  ]], {
    f(get_classname, {}),
    i(1, "クラスの説明"),
    i(0, "pass")
  })),
}
