
# 💻 Windows 11 + WezTerm + LazyVim 極上開発環境マニュアル

<!-- markdownlint-disable MD013 -->
このリポジトリ（`AppData\Local\nvim`）は、Neovim（LazyVim）の設定だけでなく、
ターミナル（WezTerm）の設定およびステルス起動ランチャーを1つに統合して管理する、自分専用の **dotfiles** です。

Eドライブ（`E:\home\username\`）のワークスペースと、Cドライブ（`AppData`）のNeovim設定をまたいだマルチドライブ運用に完全最適化されています。

---

## 📂 フォルダ構成と集約ルール

将来の LazyVim の公式アップデートや再インストール手順を邪魔しないよう、WezTerm関係の資産は `nvim/lua/wezterm/` フォルダ以下に美しく集約して管理します。

```text
AppData\Local\nvim\
├── init.lua         (LazyVim標準 config/lazyの呼び出し)
├── lazy-lock.json   (LazyVim標準)
├── lazyvim.json     (LazyVim標準)
├── LICENSE          (LazyVim標準)
├── README.md        (LazyVim の README)
├── README2.md       (このマニュアル)
└── stylua.toml      (LazyVim標準)
    ├─lua\
    ├── config\          (LazyVim標準)
    ├── plugins\         (LazyVim標準：ここに snacks.lua があります)
    └── wezterm\         (★ここにターミナル関係を完全集約)
        ├── wezterm.lua      (WezTermのメイン設定ファイル：実ファイル)
        ├── wezterm-nvim.ps1 (ステルス起動スクリプト：実ファイル)
        └── wezterm-nvim.lnk (ステルス起動用ショートカット：バックアップ用)
```

---

## 🛠️ 環境の復元・セットアップ手順（他PCへの移行時など）

別の環境や、PC再構築時にこの設定を一瞬で反映させるための手順です。

### 1. WezTerm 設定ファイルのシンボリックリンク作成

環境変数 `HOME` を `E:\home\username` にカスタマイズしているため、WezTermはEドライブ側の `.config` を最初に見に行きます。
PowerShellを**管理者権限**で起動し、以下のコマンドでこのリポジトリ内の実ファイルへとリンクを結びます。

```powershell
New-Item -ItemType SymbolicLink -Path "C:\Users\makoto\.wezterm.lua" -Target "$HOME\AppData\Local\nvim\lua\wezterm\wezterm.lua"
```

### 2. チラつきゼロ！ステルスランチャーの配置（PATHへの配置）

起動時の「一瞬黒いコンソール画面が表示されるチラつき」を100%完全に抑え込み、完全な無音・無画面で WezTerm + LazyVim を立ち上げるための設定です。

1. このフォルダにある `wezterm-nvim.lnk` を、すでにWindowsの環境変数 `PATH` が通っている独自のスクリプトフォルダ（例: `C:\bin\` など）へ**コピー**します。

2. コピーしたショートカットのプロパティを開き、**「リンク先」**が以下の記述（PowerShellの非表示モード）になっていることを確認します。

   ```text
   powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File "E:\home\username\AppData\Local\nvim\lua\wezterm\wezterm-nvim.ps1"
   ```

#### 🚀 起動のしかた

設定完了後、`Win + R`（ファイル名を指定して実行）または他のターミナルから **`wezterm-nvim`** と入力して実行するだけで、デスクトップに吸い込まれるように美しい画面が最速起動します。

---

## 🛡️ Gitのアップデートに伴う不具合への恒久対策

Git for Windowsが頻繁に自動バージョンアップされる際、インストーラーが環境変数 `PATH` の順番を勝手に書き換え、MSYS2やCygwin系の古い `git.exe` が最優先に浮上してしまう問題への対策です。

### 恒久対策：環境変数の固定

Windowsの「ユーザー環境変数」に以下を追加することで、PATHの順番がどうひっくり返ろうが、Neovimや周辺ツールが常に本物のWindowsネイティブ用Gitを直接掴むようにシステムを固定化します。

* **変数名**: `GIT_EXECUTABLE`
* **変数値**: `C:\Program Files\Git\cmd\git.exe`

---

## 🚨 LazyGit で問題（パス化け・フリーズ・所有者エラー）が発生した時の対応

EドライブからCドライブの `AppData` へ Project機能等でドライブをまたいでジャンプした際、GitおよびLazyGitがパニックを起こした時のためのトラブルシューティングです。

### 現象1：`<leader>gg` を押すとホームディレクトリ（/）直下の関係ないファイル（,wslconfigなど）が大量に出てきてフリーズする

* **原因**: ドライブをまたいだ移動直後、LazyVim標準のルート検出機能（Root Dir型）が境界線を見失い、ホームディレクトリ全体を1つの巨大なプロジェクトと誤認して全スキャンを始めてしまうため。

* **対応**: バグを誘発するルート検出をスキップし、今開いているフォルダだけをピンポイントで直接開く **`cwd` 型（大文字の `<leader>gG` と同じ挙動）** に上書きします。
  `lua/plugins/snacks.lua` の `keys` ブロックに以下のコードを適用してください。

```lua
-- lua/plugins/snacks.lua 内の keys 設定
keys = {
  {
    "<leader>gg",
    function()
      -- 自動ルート検出のバグをバイパスし、現在のフォルダ(cwd)を直接手渡して爆速起動
      Snacks.lazygit.open({ cwd = vim.fn.getcwd() })
    end,
    desc = "LazyGit (cwd)",
  },
}
```

### 現象2：`detected dubious ownership in repository` というセキュリティエラーが出る

* **原因**: `AppData\Local\nvim\lua` の所有者権限（SYSTEM等）と、現在のサインインユーザーが異なるため、最新のGitのセキュリティ機能がアクセスをブロックするため。
* **対応**: PowerShellを開き、以下のコマンドを実行してこのリポジトリ（または全フォルダ）を安全なディレクトリとしてGitシステムに明示的に登録します。

```powershell
git config --global --add safe.directory "*"
```

### 現象3：キーの誤連打等により、画面に `*q` や `fatal: bad revision` という赤いエラー文字がしつこく残り、Escを押しても解除されない

* **原因**: 意図しないキー連打で本当に `q` という名のローカルブランチが作成されてしまい、かつLazyGitがそのバグったUIの状態をWindows内の隠しキャッシュに焼き付けて記憶してしまったため。
* **対応（物理リセット）**: 一度Neovimを閉じ、PowerShellで以下のコマンドを実行して、LazyGitが間違えて記憶したUIのセッション状態（`state.yml`）のみを物理削除します。コードやGitの履歴は1ミリも壊れません。

```powershell
Remove-Item -Force "$env:LOCALAPPDATA\lazygit\state.yml" -ErrorAction SilentlyContinue
```

その後、もし本当に `q` ブランチが作られてしまっていた場合は、以下のコマンドでメインブランチに避難してから `q` を強制削除します。

```powershell
cd "C:\Users\makoto\AppData\Local\nvim\lua"
git checkout main
git branch -D q
```
