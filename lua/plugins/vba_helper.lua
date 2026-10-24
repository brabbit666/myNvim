-- lazy.nvim のためのダミーオブジェクトを return する
return {
  -- 何かしらの既存プラグインに紐付ける必要はないので、空のテーブルを定義
  dir = vim.fn.stdpath("config"), -- 自分の設定ディレクトリを仮のパスにする
  name = "vba_helper",
  
  -- Neovim起動時に実行したいコードを config の中に書く
  config = function()
    local function insert_vba_proc_names()
      local bufnr = vim.api.nvim_get_current_buf()
      local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
      local new_lines = {}
      
      local pattern = "^%s*(%a*%s*)%s*([Ss][Uu][Bb]|[Ff][Uu][Nn][Cc][Tt][Ii][Oo][Nn])%s+([%a%d_]+)"

      local i = 1
      while i <= #lines do
        local line = lines[i]
        table.insert(new_lines, line)
        
        local _, _, _, proc_type, proc_name = string.find(line, pattern)
        
        if proc_name then
          local indent = string.match(line, "^(%s*)")
          local const_line = indent .. '    Const PROC_NAME As String = "' .. proc_name .. '"'
          
          local next_line = lines[i + 1]
          
          if next_line and string.find(next_line, "Const%s+PROC_NAME") then
            table.insert(new_lines, const_line)
            i = i + 1
          else
            table.insert(new_lines, const_line)
          end
        end
        
        i = i + 1
      end

      vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, new_lines)
      print("VBAプロシージャ名の同期が完了しました！")
    end

    -- キーマップの登録
    vim.keymap.set('n', '<leader>vi', insert_vba_proc_names, { desc = "Sync VBA PROC_NAME constants" })
  end
}
