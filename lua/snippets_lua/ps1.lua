local ls = require("luasnip")
local s = ls.snippet
local i = ls.insert_node
local f = ls.function_node
local fmt = require("luasnip.extras.fmt").fmt

-- 現在の日付（YYYY/MM/DD）を取得する関数
local function get_date()
  return os.date("%Y/%m/%d")
end

-- 現在のファイル名を取得する関数
local function get_filename()
  return vim.fn.expand("%:t")
end

return {
  -- 「mmheader」と入力して展開（他と被らないように mm を付けています）
  s("mmheader", fmt([[
  <#
  .SYNOPSIS
      {}
  .DESCRIPTION
      Script Name : {}
      Created Date: {}
      Author      : {}
  #>
  ]], {
    i(1, "スクリプトの概要をここに書く"),
    f(get_filename, {}),
    f(get_date, {}),
    i(2, vim.fn.getenv("USERNAME") or "User")
  })),
}
