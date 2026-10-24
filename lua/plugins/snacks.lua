return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          projects = {
            -- 🔍 プロジェクトを検索しにいくルートディレクトリのリストを指定します
            dev = {
              "E:/home/makoto", -- あなたのメモ用フォルダのパス
              "C:/Users/makoto/AppData/Local", -- Neovimの設定フォルダ
            },
            -- もし標準以外の特殊なファイルを目印にしたい場合はここに追加します
            patterns = {
		".git",
		".obsidian",
		"pyproject.toml",
		"requirements.txt",
		".myMemo",
 		"init.lua", -- 💡 nvim 直下にある init.lua を目印にします
  		"lazy-lock.json",
 	    },
          },
        },
      },
      explorer = {
        -- 検索文字が空の状態でもソートを強制する設定
        matcher = { sort_empty = true },
        -- デフォルトのソート順を「更新日時の降順（mtime:desc）」に固定
        sort = { fields = { "mtime:desc", "file" } },
       },
    },

    -- ★【重要：この keys ブロックを追加、または既存の keys 内に追記します】
    keys = {
      -- 小文字の <leader>gg を押した時も、ホームディレクトリ（/）を誤認するRoot検出を完全にバイパスし、
      -- 100% 確実に一瞬で動く「cwd (現在開いているluaフォルダ)」で直接 LazyGit を起動するように上書きします。
      {
        "<leader>gg",
        function()
          -- Neovimが今本当に開いているディレクトリ（C:\Users\makoto\...\lua）を直接取得
          local current_dir = vim.fn.getcwd()
          
          -- ホームディレクトリ（/）の全スキャンバグを回避し、
          -- 今のフォルダ（cwd）だけをピンポイントで指定して直接LazyGitを爆速起動します
          Snacks.lazygit.open({ cwd = current_dir })
        end,
        desc = "LazyGit (cwd)",
      },
    },
  },
}
