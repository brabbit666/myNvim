return {
  {
    -- ワーニングを消すためにリポジトリ名を最新のものに変更します
    "nvim-mini/mini.pairs",
    config = function(_, opts)
      -- まずはLazyVimのデフォルト通り、mini.pairsをセットアップ
      require("mini.pairs").setup(opts)

      -- コマンドラインモード（:）での動作を、Neovimの標準機能（Expression mapping）で上書き
      vim.keymap.set("c", "'", function()
        -- コマンドモード（:）かつ、まだ文字が何も入力されていない場合
        if vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == "" then
          return "'" -- 1文字だけ入力（補完をブロック）
        else
          -- それ以外（コマンドの途中）は、mini.pairsが設定した「補完付きの挙動」を実行する
          return vim.fn.maparg("'", "c") ~= "" and vim.fn.maparg("'", "c") or "''"
        end
      end, { expr = true, replace_keycodes = true, desc = "Conditional single quote completion in command mode" })
    end,
  },
}
