return {
  "saghen/blink.cmp",
  opts = function(_, opts)
    -- 最新の仕様では、全体を制御する `enabled` 関数を使用するのが最も安全です
    opts.enabled = function()
      local ft = vim.bo.filetype
      local buftype = vim.bo.buftype

      -- 特定のファイルタイプ、および名無しの空バッファー、コマンドラインなどでは補完自体をオフにする
      if ft == "txt" or ft == "text" or ft == "" or buftype == "prompt" then
        return false
      end
      return true
    end

    -- Windows環境のRustビルドエラー対策として、完全Lua実装（超安定）への切り替えもここに内包します
    opts.fuzzy = opts.fuzzy or {}
    opts.fuzzy.implementation = "lua"

    return opts
  end,
}

