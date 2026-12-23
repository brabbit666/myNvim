local my_project_dirs = {
  vim.fn.stdpath("config"),
  "E:/Home/<username>/myMemo",
  "E:/Home/<username>/ProgStudy",
  "E:/Home/<username>/obsidian",
}

return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    keys = {
      {
        "<leader>fp",
        function()
          Snacks.picker.projects()
        end,
        desc = "Projects",
      },
    },
    opts = {
      picker = {
        sources = {
          projects = {
            projects = my_project_dirs,
            dev = {},
            recent = false,
          },
        },
      },
      explorer = {
        matcher = { sort_empty = true },
        sort = { fields = { "mtime:desc", "file" } },
      },
      lazygit = {
        cwd = function()
          local path = vim.fn.getcwd()
          path = path:gsub("^/([a-zA-Z])/", "%1:\\")
          path = path:gsub("/", "\\")
          return path
        end,
      },
    },
  },
}
