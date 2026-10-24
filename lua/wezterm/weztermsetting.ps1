# 1. Neovimのluaフォルダ内に「wezterm」フォルダを作成

$CHOME = "C:\users\makoto"

# 作成したいフォルダのパスを指定
$dirPath = "$CHOME\AppData\Local\nvim\lua\wezterm"

# 2. WezTermがこのファイルを読み込めるよう、本来の場所にシンボリックリンクを作成
#Move-Item -Path "$CHOME\.wezterm.lua" -Destination "$CHOME\AppData\Local\nvim\lua\wezterm\wezterm.lua"

# 3. WezTermがこのファイルを読み込めるよう、本来の場所にシンボリックリンクを作成
# （※PowerShellを管理者権限で実行していないとここでエラーになります）
#New-Item -ItemType SymbolicLink -Path "C:\users\makoto\.wezterm.lua" -Target "C:\users\makoto\AppData\Local\nvim\lua\wezterm\.wezterm.lua"

# 4. 起動用ショートカット（.lnk）を新設フォルダへ移動
# （※現在デスクトップ等にあるショートカットのパスを指定してください）
# Move-Item -Path "C:\users\makoto\Desktop\wezterm-nvim.lnk" -Destination "C:\users\makoto\AppData\Local\nvim\lua\wezterm\wezterm.lnk"
