vim.o.timeout = true
vim.o.timeoutlen = 500

local ok, whichkey = pcall(require, "which-key")
if not ok then
    return
end

whichkey.setup({})
