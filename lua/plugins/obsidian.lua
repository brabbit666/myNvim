return {
  -- 1. obsidian.nvim 本体設定
  {
    "epwalsh/obsidian.nvim",
    version = "*",
    lazy = false, -- 起動時に確実に常駐
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    opts = {
      mappings = {
        ["<CR>"] = {
          action = function()
            return require("obsidian").util.gf_passthrough()
          end,
          opts = { noremap = false, expr = true, buffer = true },
        },
      },
      workspaces = {
        {
          name = "obsidian",
          path = vim.fn.expand("E:/home/makoto/obsidian"),
    -- パスをすべて小文字にし、スラッシュを共通の形式（/）に整える
--    	  path = vim.fs.normalize(vim.fn.expand("e:/home/makoto/obsidian")),
--          path = vim.fs.normalize(string.lower(vim.fn.getenv("obsidian_valut_path"))),
        },
      },
      notes_subdir = "01_Inbox",
      new_notes_location = "current_dir",

      note_id_func = function(title)
        local date_str = os.date("%Y%m%d")
        math.randomseed(os.time())
        local rand_num = tostring(math.random(100000, 999999))
        local id = date_str .. rand_num

        if title ~= nil then
          local clean_title = title:gsub(" ", "-"):gsub('[\\/?%%*:|"<>]', ""):lower()
          return id .. clean_title
        else
          return id
        end
      end,
      note_path_func = function(spec)
        return spec.dir / (tostring(spec.id) .. ".md")
      end,
      daily_notes = {
        folder = "02_Dairy",
        date_format = "%Y-%m-%d",
      },
      templates = {
        folder = "98_Template",
        date_format = "%Y-%m-%d",
          time_format = "%H:%M",
      },
      attachments = {
        img_folder = "80_Attachments",
      },
      
      -- 💡 最新の obsidian.nvim での補完競合オフ設定
      completion = {
        nvim_cmp = false,
        blink = true, -- blinkがインストールされていることを明示
        min_chars = 1,
      },
    },
  },

  -- 2. blink.cmp の設定（安全に隔離して干渉を抹消）
  {
    "saghen/blink.cmp",
    opts = function(_, opts)
      -- 既存のキーマップ設定はそのまま維持
      opts.keymap = vim.tbl_deep_extend("force", opts.keymap or {}, {
        preset = "enter",
        ["<CR>"] = { "accept", "fallback" },
        ["<C-y>"] = { "accept" },
        ["<Tab>"] = { "select_next", "fallback" },
        ["<S-Tab>"] = { "select_prev", "fallback" },
      })

      -- 💡 【最重要修正】
      -- 全体(default)に埋め込むのではなく、markdownを開いた時だけ個別に割り当てます。
      -- これにより、PowerShell(.ps1)などの別言語に一切干渉しなくなります。
      opts.sources = opts.sources or {}
      opts.sources.per_filetype = opts.sources.per_filetype or {}
      
      opts.sources.per_filetype.markdown = { "lsp", "path", "snippets", "buffer", "obsidian", "obsidian_new" }

      -- 💡 壊れていた不正な providers 定義を消去し、最新の obsidian 統合仕様に合わせます
      opts.sources.providers = opts.sources.providers or {}
      opts.sources.providers.obsidian = {
        name = "obsidian",
        module = "obsidian.blink", -- ⭕ 正しいモジュール名
        score_offset = 100,
      }
      opts.sources.providers.obsidian_new = {
        name = "obsidian_new",
        module = "obsidian.blink", -- ⭕ 正しいモジュール名
        score_offset = 90,
      }

      -- trigger_characterの設定を安全に true に固定
      opts.completion = vim.tbl_deep_extend("force", opts.completion or {}, {
        trigger = {
          prefetch_on_insert = true,
          show_on_trigger_character = true,
        },
      })
    end,
  },
}
