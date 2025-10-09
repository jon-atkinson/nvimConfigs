local ok, comment = pcall(require, "Comment")
if not ok then
    return
end

local ts_ok, ts_context_commentstring = pcall(require, "ts_context_commentstring.integrations.comment_nvim")
if not ts_ok then
    vim.notify("Failed to load ts_context_commentstring integration for Comment.nvim", vim.log.levels.WARN)
end

comment.setup({
    pre_hook = ts_ok and ts_context_commentstring.create_pre_hook() or nil,
})
