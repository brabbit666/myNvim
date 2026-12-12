-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.lazyvim_python_lsp = "basedpyright"

-- ファイル読み込み時の文字コード自動判別（utf-8を最優先、次にcp932など）
vim.opt.fileencodings = { "utf-8", "cp932", "euc-jp", "iso-2022-jp", "ucs-bom", "latin1" }

-- 改行コードの自動判別（LF と CRLF の両対応）
vim.opt.fileformats = { "unix", "dos", "mac" }

-- ~/.config/nvim/lua/config/options.lua

-- クリップボードの同期を設定（LazyVimではデフォルトで有効ですが、明示的に指定する場合）
vim.opt.clipboard = "unnamedplus"

-- WSL2環境でのみWindowsのクリップボードと連携させたい場合
if vim.fn.has("wsl") == 1 then
    vim.g.clipboard = {
        name = "win32yank-wsl",
        copy = {
            ["+"] = "win32yank.exe -i --crlf",
            ["*"] = "win32yank.exe -i --crlf",
        },
        paste = {
            ["+"] = "win32yank.exe -o --lf",
            ["*"] = "win32yank.exe -o --lf",
        },
        cache_enabled = 0,
    }
end

-- ~/.config/nvim/lua/config/options.lua などの設定ファイルへ追記
if vim.fn.has("win32") == 1 then
  local powershell_options = {
    shell = vim.fn.executable("pwsh") == 1 and "pwsh" or "powershell",
    shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command ",
    shellredir = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode",
    shellpipe = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode",
    shellquote = "",
    shellxquote = "",
  }

  for option, value in pairs(powershell_options) do
    vim.opt[option] = value
  end
end

-- Markdownファイルが開かれたときだけ設定を適用する
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.breakindent = true
    vim.opt_local.linebreak = true
  end,
})

-- 環境変数の順位に依存せず、Windows本物のGitをピンポイントで呼び出す
vim.fn.setenv("GIT_EXECUTABLE", "C:\\Program Files\\Git\\cmd\\git.exe")
-- LazyGitなどの外部ツール用にも環境変数をNeovim内で上書き固定
vim.env.PATH = "C:\\Program Files\\Git\\cmd;" .. vim.env.PATH
-- LazyVim に Python のパスを設定する
vim.g.python3_host_prog = "C:/Users/makoto/.venvs/neovim/Scripts/python.exe"
