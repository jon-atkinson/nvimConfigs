require("jon.core")
require("jon.lazy")

local ok, colorscheme = pcall(require, "jon.core.colorscheme")
if ok then
    vim.cmd.colorscheme(colorscheme)
end
