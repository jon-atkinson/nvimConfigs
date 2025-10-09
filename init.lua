-- must be loaded before lazy
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("jon.lazy")
require("jon.core")
require("jon.plugins")

local ok, colorscheme = pcall(require, "jon.core.colorscheme")
if ok then
    vim.cmd.colorscheme(colorscheme)
end
