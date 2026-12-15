-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
--- IMEをオフにする関数

vim.api.nvim_create_autocmd({ "InsertLeave", "CmdlineLeave" }, {
  pattern = "*",
  callback = function()
    -- vim.fn.system("spzenhan.exe 0")
    -- 非同期で実行して、入力の引っかかりを防ぐ
    vim.fn.jobstart({ "spzenhan.exe", "0" })
  end,
})

-- Windowsスクリプト（.ps1 / .bat / .ahk / .cmd）の文字コードと改行コードを自動設定
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead", "BufWritePre" }, { -- 💡 BufWritePre（保存直前）を追加
  pattern = { "*.ps1", "*.bat", "*.ahk", "*.cmd" },
  callback = function(args)
    -- 開いたファイル、または保存しようとしているファイルの拡張子を取得
    local ext = vim.fn.fnamemodify(args.file, ":e")

    if ext == "ps1" or ext == "ahk" then
      -- PowerShell / AutoHotkey用の設定
      vim.opt_local.fileencoding = "utf-8"
      vim.opt_local.bomb = true -- 保存される瞬間にBOMを有効化
    elseif ext == "bat" or ext == "cmd" then
      -- バッチファイル用の設定
      vim.opt_local.fileencoding = "cp932"
      vim.opt_local.fileformat = "dos"
    end
  end,
})

-- .bas ファイルを開いたときに、ファイルタイプを「vb」に自動設定する
-- .pss, .psm1, .psd1ファイルを開いたときに、ファイルタイプを「powershell」に自動設定する
vim.filetype.add({
  extension = {
    bas = "vb",
  },
})

-- 最後のバッファを閉じた時にサイドバーを閉じてダッシュボードを開く
vim.api.nvim_create_autocmd("BufDelete", {
  group = vim.api.nvim_create_augroup("dashboard_on_empty", { clear = true }),
  callback = function(ev)
    vim.schedule(function()
      local listed_bufs = vim.tbl_filter(function(buf)
        return vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted and buf ~= ev.buf
      end, vim.api.nvim_list_bufs())

      local is_empty = #listed_bufs == 0
        or (
          #listed_bufs == 1
          and vim.api.nvim_buf_get_name(listed_bufs[1]) == ""
          and vim.bo[listed_bufs[1]].filetype == ""
          and not vim.bo[listed_bufs[1]].modified
        )

      if is_empty then
        -- サイドバー（Neo-tree / Snacks Explorer）のウィンドウがあれば閉じる
        for _, win in ipairs(vim.api.nvim_list_wins()) do
          local buf = vim.api.nvim_win_get_buf(win)
          local ft = vim.bo[buf].filetype
          if ft == "neo-tree" or ft == "snacks_picker_list" then
            pcall(vim.api.nvim_win_close, win, true)
          end
        end

        Snacks.dashboard.open()
      end
    end)
  end,
})
