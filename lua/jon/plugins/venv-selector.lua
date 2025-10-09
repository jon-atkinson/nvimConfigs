local ok, venv_selector = pcall(require, "venv-selector")
if not ok then
    return
end

venv_selector.setup({
    name = ".venv",
    search_workspace = true,
    search_venv_managers = { "uv", "venv", "poetry", "pipenv" },
    auto_refresh = true,
    notify_user_on_activate = true,
})

keys = {
vim.keymap.set("n", "<leader>vs", "<cmd>VenvSelect<cr>", { desc = "Select VirtualEnv" })
vim.keymap.set("n", "<leader>vc", "<cmd>VenvSelectCached<cr>", { desc = "Select Cached Venv" })
