-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- 2025/08/04 新規 LazyVim
-- インサートモードを抜ける
---@diagnostic disable: undefined-global
vim.keymap.set("i", "jj", "<ESC>", { silent = true })
vim.keymap.set("i", " っｊ", "<ESC>", { silent = true })
vim.keymap.set("i", "っj", "<ESC>", { silent = true })

--- ノーマルモード
vim.keymap.set("n", ";", ":")

-- 文字列を挿入する関数を定義
local function insert_image_dir_string()
  local str = "../images/"
  -- 現在のカーソル位置に挿入
  vim.api.nvim_put({ str }, "c", true, false)
end

-- キーマッピング: <leader>i で呼び出す
vim.keymap.set("n", "<leader>i", insert_image_dir_string, { noremap = true, silent = true })

local function getLastFolderName(path)
  -- 最後の / または \ の後に続く部分をキャプチャする
  local folderName = path:match("[/\\]([^/\\]+)$")
  if not folderName then
    ---- 末尾に / または \ がある場合
    folderName = path:match("[/\\]([^/\\]*)[/\\]$")
  end
  return folderName
end

local folders = {
  a = "E:/Home/makoto",
  b = "E:/Home/makoto/myMemo",
  c = "E:/Home/makoto/obsidian",
  d = "C:/users/makoto/AppData/local/nvim",
  e = "E:/Home/makoto/Documents/AnkiDataFolder/makoto/collection.media",
  f = "~/obsidian/98_Template/scripts",
  k = "E:/Home/makoto/00かぐらスキースクール/預金",
}

for key, path in pairs(folders) do
  vim.keymap.set("n", "<leader>D" .. key, function()
    vim.cmd("cd " .. path)
    print("📂 Switched to: " .. getLastFolderName(path))
    --  end, { desc = "Switch to " .. key })
  end, { desc = "Switch to " .. key .. ": " .. getLastFolderName(path) })
end
vim.keymap.set("n", "<leader>D" .. "S", function()
  Snacks.dashboard.open()
end, { desc = "Switched to Dashboard" })
local wk = require("which-key")
vim.defer_fn(function()
  require("which-key").add({
    { "<leader>D", group = "directories" },
  })
end, 100)
-- wk.add({
--   { "<leader>d", group = "Directories or Dashboard" }, -- ここで <leader>d に名前を割り当てる
-- })
-- wk.register({
--  ["<leader>d"] = { name = "Directories" },
-- })

local folders1 = {
  a = "E:/Home/makoto/obsidian",
  b = "E:/Home/makoto/obsidian/01_Inbox",
  c = "E:/Home/makoto/obsidian/03_English",
  d = "E:/Home/makoto/obsidian/03_English/031_General",
  e = "E:/Home/makoto/obsidian/03_English/032_Pronunciation",
}

for key, path in pairs(folders1) do
  vim.keymap.set("n", "<leader>o" .. key, function()
    vim.cmd("cd " .. path)
    print("📂 Switched to: " .. getLastFolderName(path))
    --  end, { desc = "Switch to " .. key })
  end, { desc = "Switch to " .. key .. ": " .. getLastFolderName(path) })
end
vim.defer_fn(function()
  require("which-key").add({
    { "<leader>o", group = "obsidian directories" },
  })
end, 100)

vim.api.nvim_create_user_command("CloseAndHome", function()
  local bufnr = vim.api.nvim_get_current_buf()
  Snacks.dashboard.open()
  vim.api.nvim_buf_delete(bufnr, { force = true })
end, { desc = "現在のバッファを閉じてダッシュボードに戻る" })

vim.api.nvim_create_user_command("Home", function()
  vim.cmd("bd")
  Snacks.dashboard.open()
end, { desc = "Close buffer and open Dashboard" })

-- Windowsクリップボードから矩形（Box）貼り付けを実行し、通知する
vim.keymap.set("n", "<leader>bx", function()
  -- 1. クリップボード（+レジスタ）のデータを取得
  local content = vim.fn.getreg("+")

  -- 2. レジスタのタイプを 'b' (Blockwise/矩形) に変更
  vim.fn.setreg("+", content, "b")

  -- 3. 貼り付けを実行
  vim.cmd('normal! "+p')

  -- 4. 処理内容をLazyVim風のきれいな通知（Noice/Notify）で表示
  vim.notify("クリップボードの内容を矩形(Box)として貼り付けました", vim.log.levels.INFO, {
    title = "Clipboard",
  })
end, { desc = "Windowsから矩形(Box)貼り付け" })

-- :BatSave [ファイル名] で、すべてを設定してWindows11向けに保存する
vim.api.nvim_create_user_command("BatSave", function(opts)
  -- 引数（ファイル名）がない場合はエラーを出す
  if opts.args == "" then
    vim.notify("ファイル名を指定してください。例: :BatSave test.bat", vim.log.levels.ERROR)
    return
  end

  vim.opt_local.fileencoding = "cp932" -- Shift-JIS拡張
  vim.opt_local.fileformat = "dos" -- CRLF
  vim.opt_local.filetype = "dos" -- 構文ハイライト

  -- 指定されたファイル名で上書き保存
  vim.cmd("write! " .. opts.args)
end, { nargs = 1, complete = "file" })

-- :Bat コマンドで現在のバッファを cp932 / CRLF に設定
vim.api.nvim_create_user_command("Bat", function()
  vim.opt_local.fileencoding = "cp932"
  vim.opt_local.fileformat = "dos"
  print("Set to cp932 & CRLF for BAT")
end, {})

local map = vim.keymap.set

-- Obsidianコマンドのショートカット設定
map("n", "<leader>on", "<cmd>ObsidianNew<cr>", { desc = "Obsidian: New Note" })
map("n", "<leader>oo", "<cmd>ObsidianOpen<cr>", { desc = "Obsidian: Open in App" })
map("n", "<leader>os", "<cmd>ObsidianSearch<cr>", { desc = "Obsidian: Search" })
map("n", "<leader>ot", "<cmd>ObsidianTemplate<cr>", { desc = "Obsidian: Insert Template" })
map("n", "<leader>od", "<cmd>ObsidianToday<cr>", { desc = "Obsidian: Today's Note" })

-- ==========================================
-- VBAサンプルデータベース設定 (fzf-lua版)
-- ==========================================

-- パスの設定（バックスラッシュは2つ重ねます）
local bas_sample_path = vim.fn.expand("E:/Home/makoto/myMemo/vba_sample")

-- ------------------------------------------
-- 1. fzf-lua 一発検索キーマップ
-- ------------------------------------------

-- ファイル名検索 (files) -> <leader>sf
vim.keymap.set("n", "<leader>sf", function()
  require("fzf-lua").files({
    prompt = "VBA Samples (File) > ",
    cwd = bas_sample_path,
  })
end, { desc = "Search VBA Sample Files (fzf)" })

-- 中身のテキスト検索 (live_grep) -> <leader>sg (Windowsエラー完全対策・スペース2回切り替え版)
-- 中身のテキスト検索 (live_grep) -> <leader>sg (LazyVim完全対応・エラー対策版)
vim.keymap.set("n", "<leader>sg", function()
  -- LazyVimの共通ピッカー機能を使って、fzf-luaのlive_grepを呼び出す
  -- これにより、LazyVimのプロジェクトルート自動判定を「明示的に無効化」できます
  LazyVim.pick("live_grep", {
    prompt = "VBA Samples (Grep) > ",
    cwd = bas_sample_path,
    root = false, -- これでカレントディレクトリへの自動切り替えを完全に防ぎます
  })()
end, { desc = "Grep VBA Sample Code (fzf)" })

-- ------------------------------------------
-- 2. 連番ファイル自動生成機能 -> <leader>sn
-- ------------------------------------------

local function create_next_vba_sample()
  -- フォルダが存在しない場合は作成
  if vim.fn.isdirectory(bas_sample_path) == 0 then
    vim.fn.mkdir(bas_sample_path, "p")
  end

  -- Windowsの dir コマンドを使ってファイル一覧を取得し、最大連番を探す
  local max_num = 0
  local cmd = 'dir /b "' .. bas_sample_path .. '" 2>nul'
  local p = io.popen(cmd)

  if p then
    for file in p:lines() do
      -- sampleXX.bas から数字部分を抽出
      local num = file:match("^sample(%d+)%.bas$")
      if num then
        local n = tonumber(num)
        if n > max_num then
          max_num = n --[[@as integer]]
        end
      end
    end
    p:close()
  end

  -- 次の番号を決定 (2桁ゼロ埋め、例: 01, 02...)
  local next_num = string.format("%02d", max_num + 1)
  local new_filename = "sample" .. next_num .. ".bas"
  local new_filepath = bas_sample_path .. "\\" .. new_filename

  -- 新しいファイルをNeovimで開く
  vim.cmd("edit " .. vim.fn.fnameescape(new_filepath))

  -- 新規ファイルの場合のみ、テンプレート（ヘッダー）を挿入
  local buf = vim.api.nvim_get_current_buf()
  if vim.api.nvim_buf_line_count(buf) == 1 and vim.api.nvim_buf_get_lines(buf, 0, -1, false)[1] == "" then
    local template = {
      "' 【機能概要】",
      "' 【タグ】",
      "' --------------------------------------------------",
      "Sub SampleMacro" .. next_num .. "()",
      "    ",
      "End Sub",
    }
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, template)
    -- カーソルを1行目の「【機能概要】」の末尾に移動
    vim.api.nvim_win_set_cursor(0, { 1, #template[1] })
    -- すぐに入力できるようインサートモードで開始
    vim.cmd("startinsert!")
  end
end

-- ファイルのエンコード、改行コード変更 キーマップの登録
vim.keymap.set("n", "<leader>sn", create_next_vba_sample, { desc = "Create Next VBA Sample File" })

-- Shift_JIS (cp932) & CRLF (dos) へ変換して保存
vim.keymap.set("n", "<Leader>tos", function()
  vim.cmd("set local fileformat=dos")
  vim.cmd("set local fileencoding=cp932")
  vim.cmd("write")
  print("Saved as Shift_JIS / CRLF")
end, { desc = "Convert to SJIS/CRLF and save" })

-- UTF-8 & LF (unix) へ変換して保存
vim.keymap.set("n", "<Leader>tou", function()
  vim.cmd("set local fileformat=unix")
  vim.cmd("set local fileencoding=utf-8")
  vim.cmd("write")
  print("Saved as UTF-8 / LF")
end, { desc = "Convert to UTF-8/LF and save" })

-- ターミナルモードからノーマルモードに Ctrl + o
-- vim.keymap.set("t", "<C-o>", [[<C-\><C-n>]], { desc = "Exit terminal mode smoothly" })

-- ターミナルモードからノーマルモードにエスケープ（Ctrl + \ の後に Ctrl + n を押すのが面倒な場合）
-- vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

-- LazyVim標準のターミナル（フローティング型）をF4に割り当てる場合
-- vim.keymap.set({ "n", "t" }, "<F4>", function() LazyVim.terminal() end, { desc = "Terminal (Root Dir)" })

-- 1. 現状お使いの <F4> でのターミナルトグル設定（toggletermの機能を呼び出し）
vim.keymap.set({ "n", "t" }, "<F4>", "<cmd>ToggleTerm<cr>", { desc = "Toggle Terminal" })

-- 2. Python用：今開いているファイルを、そのフォルダーに一時移動して実行
vim.keymap.set("n", "<leader>rp", function()
  local file = vim.fn.expand("%:p")
  local dir = vim.fn.expand("%:p:h")
  -- toggleterm の引数を使って指定フォルダーで実行
  vim.cmd(string.format("ToggleTerm dir=%s command='python %s'", vim.fn.fnameescape(dir), vim.fn.fnameescape(file)))
end, { desc = "Run Python script in its directory" })

-- 3. PowerShell用：今開いているファイルを、そのフォルダーに一時移動して実行
vim.keymap.set("n", "<leader>rs", function()
  local file = vim.fn.expand("%:p")
  local dir = vim.fn.expand("%:p:h")
  -- Windows環境を想定し、pwsh でスクリプトを実行
  vim.cmd(string.format("ToggleTerm dir=%s command='pwsh -File %s'", vim.fn.fnameescape(dir), vim.fn.fnameescape(file)))
end, { desc = "Run PowerShell script in its directory" })

-- <leader>h で現在の行位置のまま秀丸エディタで開く
vim.keymap.set("n", "<leader>h", function()
  local file = vim.fn.expand("%:p")
  if file == "" then
    vim.notify("ファイルが保存されていません", vim.log.levels.WARN)
    return
  end

  -- 現在の行番号と列番号を取得
  local line = vim.fn.line(".")
  local col = vim.fn.col(".")

  -- 秀丸エディタの起動オプション /j行番号,列番号 を組み立てて非同期起動
  vim.system({ "hidemaru.exe", string.format("/j%d,%d", line, col), file }, { detach = true })
end, { desc = "Open in Hidemaru" })

-- Markdown 用の軽量 TODO キーマップ
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown" },
  callback = function(event)
    local opts = { buffer = event.buf, silent = true }

    -- 1. チェックボックスのトグル（未作成の行なら "- [ ] " を付与）
    local function toggle_checkbox()
      local line = vim.api.nvim_get_current_line()
      local new_line

      if line:match("^(%s*[-*+]%s+)%[%s%]") then
        -- [ ] -> [x]
        new_line = line:gsub("^(%s*[-*+]%s+)%[%s%]", "%1[x]", 1)
      elseif line:match("^(%s*[-*+]%s+)%[[xX]%]") then
        -- [x] -> [ ]
        new_line = line:gsub("^(%s*[-*+]%s+)%[[xX]%]", "%1[ ]", 1)
      elseif line:match("^(%s*[-*+]%s+)") then
        -- 箇条書き "- text" -> "- [ ] text"
        new_line = line:gsub("^(%s*[-*+]%s+)", "%1[ ] ", 1)
      else
        -- 通常の行 -> "- [ ] text"（インデント維持）
        new_line = line:gsub("^(%s*)", "%1- [ ] ", 1)
      end

      vim.api.nvim_set_current_line(new_line)
    end

    -- 2. 次の行に新しいチェックボックスを作成（インデント引き継ぎ）
    local function new_checkbox_below()
      local line = vim.api.nvim_get_current_line()
      local indent = line:match("^(%s*)") or ""
      local row = vim.api.nvim_win_get_cursor(0)[1]
      vim.api.nvim_buf_set_lines(0, row, row, false, { indent .. "- [ ] " })
      vim.api.nvim_win_set_cursor(0, { row + 1, #indent + 6 })
      vim.cmd("startinsert!")
    end

    -- キーマップ設定（お好みで変更可能）
    vim.keymap.set("n", "<leader>tt", toggle_checkbox, vim.tbl_extend("force", opts, { desc = "Toggle TODO checkbox" }))
    vim.keymap.set("n", "<leader>tn", new_checkbox_below, vim.tbl_extend("force", opts, { desc = "New TODO below" }))

    -- Insert モードで <C-l> 押下時も素早くチェックボックス挿入
    vim.keymap.set("i", "<C-l>", "- [ ] ", vim.tbl_extend("force", opts, { desc = "Insert TODO checkbox" }))
  end,
})

-- 未完了 TODO（- [ ]）を横断検索するショートカット
vim.keymap.set("n", "<leader>ft", function()
  -- Snacks.picker を使う場合（現行 LazyVim 標準）
  Snacks.picker.grep({
    search = "- [ ]",
    args = { "--fixed-strings" }, -- 正規表現ではなく文字列そのまま "- [ ]" を検索
  })

  -- ※ もし Telescope を使っている環境の場合は上の Snacks を消して以下を有効化してください
  -- require("telescope.builtin").grep_string({
  --   search = "- [ ]",
  --   use_regex = false,
  -- })
end, { desc = "Find incomplete TODOs (- [ ])" })

-- 全角括弧の自動閉じ・スキップ・ビジュアル囲み・ペア削除（完全修正版）
local jp_pairs = {
  ["（"] = "）",
  ["「"] = "」",
  ["『"] = "』",
  ["【"] = "】",
  ["［"] = "］",
  ["｛"] = "｝",
  ["〈"] = "〉",
  ["《"] = "》",
}

local jp_close = {}
for open, close in pairs(jp_pairs) do
  jp_close[close] = open
end

-- 1 & 2. インサートモード：InsertCharPre で自動閉じ＆スキップ
vim.api.nvim_create_autocmd("InsertCharPre", {
  group = vim.api.nvim_create_augroup("JpAutoPairs", { clear = true }),
  callback = function()
    local char = vim.v.char
    local close = jp_pairs[char]

    if close then
      vim.v.char = char .. close
      vim.api.nvim_feedkeys(vim.keycode("<C-g>U<Left>"), "n", false)
      return
    end

    if jp_close[char] then
      local line = vim.api.nvim_get_current_line()
      local col = vim.fn.charcol(".")
      if vim.fn.strcharpart(line, col - 1, 1) == char then
        vim.v.char = ""
        vim.api.nvim_feedkeys(vim.keycode("<C-g>U<Right>"), "n", false)
      end
    end
  end,
})

-- 3. ビジュアルモード：選択した文字を括弧で囲む
for open, close in pairs(jp_pairs) do
  vim.keymap.set("x", open, "c" .. open .. '<C-r>"' .. close .. "<Esc>", {
    desc = "Surround selection with " .. open .. close,
  })
end

-- 4. インサートモード：空のペアの中で Backspace を押したらペアごと削除
vim.keymap.set("i", "<BS>", function()
  local line = vim.api.nvim_get_current_line()
  local col = vim.fn.charcol(".")
  if col > 1 then
    local around = vim.fn.strcharpart(line, col - 2, 2)
    for open, close in pairs(jp_pairs) do
      if around == open .. close then
        return "<Del><BS>"
      end
    end
  end

  -- 半角ペア（mini.pairs）の判定：空の半角ペアなら同様に <Del><BS>
  if _G.MiniPairs then
    local prev_char = vim.fn.strcharpart(line, col - 2, 1)
    local next_char = vim.fn.strcharpart(line, col - 1, 1)
    local half_pairs = { ["("] = ")", ["["] = "]", ["{"] = "}", ['"'] = '"', ["'"] = "'", ["`"] = "`" }
    if half_pairs[prev_char] == next_char then
      return "<Del><BS>"
    end
  end

  return "<BS>"
end, { expr = true, replace_keycodes = true, desc = "Delete empty bracket pair" })
