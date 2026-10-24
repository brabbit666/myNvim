return {
  -- （上に先ほどの tokyonight の設定がすでにある状態）
  {
    "folke/tokyonight.nvim",
    lazy = true,
    opts = {
      on_highlights = function(hl, c)
        hl.Comment = { fg = "#ff9e64", italic = true }
      end,
    },
  },

  -- 👇 ここからを追加（合体）します
  {
    "nvim-mini/mini.hipatterns",
    -- Neovimが起動して画面が表示されたら（BufReadPost）、すぐにこのプラグインを起動する
    -- event = "BufReadPost",
    -- BufReadPostでは、反応しないの、以下に変更 2026/09/21
    -- LazyVimの遅延ルールを完全に突破して、Neovim起動と同時に強制読み込みする
    lazy = false,
    -- 念のため起動イベントも一番早いタイミング（VimEnter）を指定
    event = "VimEnter",
    opts = {},
  },
}
