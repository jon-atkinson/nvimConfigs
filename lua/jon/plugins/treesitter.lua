local ok, ts_configs = pcall(require, "nvim-treesitter.configs")
if not ok then
    return
end

local has_autotag, autotag = pcall(require, "nvim-ts-autotag")
if not has_autotag then
    vim.notify("nvim-ts-autotag not found; autotagging disabled", vim.log.levels.WARN)
end

treesitter.setup({
  highlight = {
    enable = true,
  },
  -- enable indentation
  indent = { enable = true },
  -- enable autotagging (w/ nvim-ts-autotag plugin)
  autotag = {
    enable = true,
  },
  -- ensure these language parsers are installed
  ensure_installed = {
    "json",
    "javascript",
    "typescript",
    "tsx",
    "yaml",
    "html",
    "css",
    "markdown",
    "markdown_inline",
    "bash",
    "lua",
    "vim",
    "dockerfile",
    "gitignore",
    "vimdoc",
    "c",
  },
  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection = "<C-space>",
      node_incremental = "<C-space>",
      scope_incremental = false,
      node_decremental = "<bs>",
    },
  },
})
