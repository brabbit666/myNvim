local wezterm = require 'wezterm'

local config = {}

if wezterm.config_builder then
  config = wezterm.config_builder()
end

-- 1. 基本動作設定（将来のトラブルを防ぐ必須の2行）
config.automatically_reload_config = true
config.use_ime = true

-- カラースキームの設定
-- config.color_scheme = 'AdventureTime'
config.color_scheme = 'Snazzy'

-- 背景透過
config.window_background_opacity = 0.85

-- 最初からフルスクリーンで起動
-- local mux = wezterm.mux
-- wezterm.on("gui-startup", function(cmd)
--     local tab, pane, window = mux.spawn_window(cmd or {})
--     window:gui_window():toggle_fullscreen()
-- end)

-- ショートカットキー設定
--[[
local act = wezterm.action
config.keys = {
  -- Alt(Opt)+Shift+Fでフルスクリーン切り替え
  {
    key = 'f',
    mods = 'SHIFT|META',
    action = wezterm.action.ToggleFullScreen,
  },
  -- Ctrl+Shift+tで新しいタブを作成
  {
    key = 't',
    mods = 'SHIFT|CTRL',
    action = act.SpawnTab 'CurrentPaneDomain',
  },
  -- Ctrl+Shift+dで新しいペインを作成(画面を分割)
  {
    key = 'd',
    mods = 'SHIFT|CTRL',
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
  },
}
]]

-- フォントの設定
-- config.font = wezterm.font("HackGen", {weight="Medium", stretch="Normal", style="Normal"})
config.font = wezterm.font("Moralerspace Neon HW")

-- フォントサイズの設定
config.font_size = 12

-- ★ 追加：タブが1つのときはタブバーを隠す
config.hide_tab_bar_if_only_one_tab = true

-- ウィンドウサイズの指定（文字数単位の「列数」と「行数」）
config.initial_cols = 120
config.initial_rows = 35

-- 【タイトルバーをダークモードにする設定】
--[[
config.window_frame = {
  -- Windows 11 のタイトルバーの背景色をダーク（黒系）にする
  inactive_titlebar_bg = '#1a1a1a',
  active_titlebar_bg = '#1a1a1a',
}
]]

-- タイトルバー（タイトル）を非表示にする設定
-- config.window_decorations = 'RESIZE'

-- ==========================================
-- ★ ここから追加：カーソルの文字被り解消設定
-- ==========================================
config.colors = {
  -- カーソル自体の色（Snazzyの雰囲気に合う薄いグレー）
  cursor_bg = '#a0a0a0',
  -- カーソルが文字の上に乗ったときの「文字の色」（黒にして浮き出させる）
  cursor_fg = '#000000', 
  -- カーソルの枠線の色
  cursor_border = '#a0a0a0',
}

-- ==========================================
-- Windows 11 快適化設定 (余計な機能はOFF)
-- ==========================================
config.default_prog = { 'powershell.exe', '-NoLogo' }

config.default_prog = { 'pwsh.exe', '-NoLogo' }

-- ==========================================
-- カーソルの形状（点滅する四角ブロック）
config.default_cursor_style = 'BlinkingBlock'
-- ==========================================

-- Start with WSL

-- Changing the default program: wsl
-- config.default_prog = { "wsl.exe", "--distribution", "Ubuntu-24.04", "--cd", "~" }
-- config.default_prog = { 'wsl' }

-- and finally, return the configuration to wezterm

return config
-- "c:\Program Files\WezTerm\wezterm-gui.exe" start --cwd E:\Home\makoto\myMemo -- pwsh -Command "nvim.exe"