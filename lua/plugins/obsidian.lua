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
--        nvim_cmp = false,
--        blink = true, -- blinkがインストールされていることを明示
        min_chars = 1,
      },
    },
  },
}

