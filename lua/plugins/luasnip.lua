return {
  "L3MON4D3/LuaSnip",
  opts = function(_, opts)
    -- LazyVimのデフォルト設定を維持しつつ、自作パスを追加
    local config_dir = vim.fn.stdpath("config")

    -- VSCode形式（JSON）のパスを追加
    require("luasnip.loaders.from_vscode").lazy_load({
      paths = { config_dir .. "/lua/vscode_snippets" },
    })

    -- Lua形式のスニペットのパスを追加
    require("luasnip.loaders.from_lua").lazy_load({
      paths = { config_dir .. "/lua/snippets_lua" },
    })

    -- 履歴の保持などの基本設定を追加
    opts.history = true
    opts.delete_check_events = "TextChanged"
  end,
}
