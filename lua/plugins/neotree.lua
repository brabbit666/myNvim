return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      window = {
        width = 30, -- 必要に応じてツリーの幅を調整（デフォルトは30）
      },
      filesystem = {
        -- 現在アクティブなバッファ（ファイル）のプロジェクトルートへ、
        -- Neo-treeのルート（ディレクトリの起点）を自動で切り替えます
        sync_root_with_cwd = true,
        respect_buf_cwd = true,
        update_focused_file = {
          enable = true,
          update_root = true,
        },
      },
    },
  },
}
