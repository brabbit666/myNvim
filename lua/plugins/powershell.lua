return {
  -- 1. 構文ハイライトを綺麗にする (Treesitter)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        table.insert(opts.ensure_installed, "powershell")
      end
    end,
  },

  -- 2. LSP を自動インストール対象にする
  {
    "mason-org/mason-lspconfig.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      table.insert(opts.ensure_installed, "powershell_es")
    end,
  },

  -- 3. LSPの挙動を設定する (💡ここを修正します)
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      
      opts.servers.powershell_es = {
        -- 💡 filetypes = { "ps1" } の行を削除（またはコメントアウト）します。
        -- これにより、Neovim標準のファイルタイプ（ps1 / powershellの両方）に自動で追従します。
        -- 💡 フォルダを開いていなくても、単体の.ps1ファイルだけでLSPを強制起動させます
        single_file_support = true,

        cmd = { "pwsh", "-NoLogo", "-NoProfile", "-ExecutionPolicy", "Bypass" },
        init_options = {
          enableProfileLoading = false,
        },
        settings = {
          powershell = {
            powerShellExePath = "pwsh.exe",
            -- ※もしPowerShell 7 (pwsh) をインストールしておらず、Windows標準の5.1をお使いの場合は、
            -- 上の「pwsh.exe」の行を消して、下の行のコメントアウトを外してください。
            -- powerShellExePath = "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe",
            codeFormatting = { Preset = "OTBS" },
          },
        },
      }
    end,
  },
}
