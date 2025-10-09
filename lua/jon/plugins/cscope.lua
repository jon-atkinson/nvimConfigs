local ok, cscope = pcall(require, "cscope_maps")
if not ok then
    vim.notify("Failed to load cscope_maps.nvim", vim.log.levels.ERROR)
    return
end

cscope.setup({})
