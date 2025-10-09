local ok, harpoon = pcall(require, "harpoon")
if not ok then
    return
end

harpoon.setup({
    menu = {
        width = vim.api.nvim_win_get_width(0) - 4,
    }                                                                                                                      
})

vim.keymap.set("n", "<leader>ha", function() harpoon:list():append() end, { desc = "Add to Harpoon" })
vim.keymap.set("n", "<leader>hh", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "Toggle Harpoon" })
