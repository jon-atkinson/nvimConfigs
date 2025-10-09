require("jon.core")

vim.cmd([[packloadall]])
require("jon.plugins")

local ok, colorscheme = pcall(require, "jon.core.colorscheme")
if ok then
    vim.cmd.colorscheme(colorscheme)
end
