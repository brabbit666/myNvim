-- lua/plugins/lualine.lua
return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  opts = function(_, opts)
    -- 1. エンコーディングとBOMの文字列を生成する関数
    local function fileencoding_with_bom()
      local fenc = vim.bo.fileencoding ~= "" and vim.bo.fileencoding or "utf-8"
      if vim.bo.bomb then
        fenc = fenc .. " [BOM]"
      end
    -- 現在の改行コードを取得（unix, dos など）
      local ff = vim.opt.fileformat:get()
    -- 最終的な文字列形式 「文字コード[改行コード]」 を組み立てて返す
      fenc = string.format("%s[%s]", fenc, ff)
      return fenc
    end

    -- 2. opts.sections が存在することを確認
    opts.sections = opts.sections or {}
--[[ AIの指摘で次のように変更
    opts.sections.lualine_x = opts.sections.lualine_x or {}
]]
  -- 元々あった "encoding"（文字コードのみ）を表示から完全に排除します
    opts.sections.lualine_x = {
      {
        fileencoding_with_bom,
        color = { fg = "#ff9e3b" }, -- オレンジ色の文字
      },
      -- 必要に応じて、LazyVimの他のデフォルトコンポーネント（ファイルタイプなど）を後ろに並べることも可能
      -- "filetype" 
    }
--[[
    -- 3. 強制的に lualine_x の先頭（または2番目）に挿入する
    table.insert(opts.sections.lualine_x, 1, {
      fileencoding_with_bom,
      color = { fg = "#ff9e3b" }, -- 目立たせるために文字色をオレンジ系に（お好みで消してOKです）
    })
]]
  end,
}

--[[
return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    -- ステータスラインの右側（lualine_x）にある標準の「文字コードのみ」の表示を置き換えます
    for i, component in ipairs(opts.sections.lualine_x) do
      if component == "encoding" or (type(component) == "table" and component == "encoding") then
        opts.sections.lualine_x[i] = {
          function()
            -- 現在の文字コードを取得（設定が空ならNeovimの内部エンコードを使用）
            local fenc = vim.opt.fileencoding:get()
            fenc = (fenc ~= "") and fenc or vim.opt.encoding:get()
            
            -- 現在の改行コードを取得（unix, dos など）
            local ff = vim.opt.fileformat:get()
            
            -- UTF-8 かつ BOM付き (&bomb) の場合、文字コードの後ろに [BOM] を付与する
            if fenc == "utf-8" and vim.bo.bomb then
              fenc = fenc .. "[BOM]"
            end
            
            -- 最終的な文字列形式 「文字コード[改行コード]」 を組み立てて返す
            return string.format("%s[%s]", fenc, ff)
          end,
          -- LazyVimのデフォルトの色味（Specialコンポーネントの色）に合わせる
          color = { fg = Snacks.util.color("Special") },
        }
        break
      end
    end
  end,
}

--旧バージョン
return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  opts = function(_, opts)
    -- 1. エンコーディングとBOMの文字列を生成する関数
    local function fileencoding_with_bom()
      local fenc = vim.bo.fileencoding ~= "" and vim.bo.fileencoding or "utf-8"
      if vim.bo.bomb then
        return fenc .. " [BOM]"
      end
      return fenc
    end

    -- 2. opts.sections が存在することを確認
    opts.sections = opts.sections or {}
    opts.sections.lualine_x = opts.sections.lualine_x or {}

    -- 3. 強制的に lualine_x の先頭（または2番目）に挿入する
    table.insert(opts.sections.lualine_x, 1, {
      fileencoding_with_bom,
      color = { fg = "#ff9e3b" }, -- 目立たせるために文字色をオレンジ系に（お好みで消してOKです）
    })
  end,
}
]]