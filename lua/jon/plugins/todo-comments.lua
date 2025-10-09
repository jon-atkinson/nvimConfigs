local ok, todo_comments = pcall(require, "todo-comments")
if not ok then
    return
end

todo_comments.setup()

local keymap = vim.keymap

keymap.set("n", "]t", function()
  todo_comments.jump_next()
end, { desc = "Next todo comment" })

keymap.set("n", "[t", function()
  todo_comments.jump_prev()
end, { desc = "Previous todo comment" })
