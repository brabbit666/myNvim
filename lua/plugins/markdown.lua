return {
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    -- 💡 build = function() ... を削除し、以下の文字列指定に変更します。
    -- これにより、lazy.nvim が適切なディレクトリ（カレントディレクトリ）に自動で移動してからビルドを実行してくれます。
    build = "npx --yes ./app/install.js",
    -- 💡 keys を追加してショートカットキーを登録します
    keys = {
      {
        "<leader>mp", -- 割り当てたいキー（スペースキーを押した後に m, p と連続で押す）
        "<cmd>MarkdownPreviewToggle<cr>", -- 実行するコマンド
        desc = "Markdown Preview Toggle", -- LazyVimのメニュー（which-key）に表示される説明文
        ft = "markdown", -- Markdownファイルを開いてnvimいるときだけ有効にする
      },
    },
    config = function()
      -- スラッシュ形式で安全に指定
      vim.g.mkdp_browser = "C:/Program Files (x86)/Google/Chrome/Application/chrome.exe"
      -- 【重要】Windowsのパスはバックスラッシュを2つ（\\）重ねてエスケープするか、
      -- スラッシュ（/）に置き換えて記述します。
      -- パターンB: Microsoft Edge を指定する場合（Chromeの代わりに使う場合はこちら）
      -- vim.g.mkdp_browser = "C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"
    end,
  },
}
