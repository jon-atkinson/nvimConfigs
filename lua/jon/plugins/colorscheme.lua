pcall(function()
    local gruvbox = require("gruvbox")
    gruvbox.setup({
        contrast = "hard",
    })
    vim.g.gruvbox_contrast_dark = "hard"
end)

pcall(function()
    local synthweave = require("synthweave")
    synthweave.colorscheme("synthweave")
end)

pcall(function()
  require("tokyonight")
end)

pcall(function()
  require("catppuccin")
end)

pcall(function()
  require("moonfly")
end)

pcall(function()
  require("nightfly")
end)

pcall(function()
  require("nord")
end)

pcall(function()
  require("kanagawa")
end)

pcall(function()
  require("rose-pine")
end)
