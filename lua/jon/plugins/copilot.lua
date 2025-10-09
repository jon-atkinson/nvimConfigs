local ok, copilot = pcall(require, "copilot")
if not ok then
    vim.notify("Failed to load copilot.lua", vim.log.levels.ERROR)
else
    copilot.setup({
        suggestion = { enabled = false },
        panel = { enabled = false },
    })
end

local cmp_ok, copilot_cmp = pcall(require, "copilot_cmp")
if not cmp_ok then
    vim.notify("Failed to load copilot-cmp", vim.log.levels.ERROR)
else
    copilot_cmp.setup()
end
