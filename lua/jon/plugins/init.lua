local plugin_path = vim.fn.stdpath("config") .. "/lua/jon/plugins"

for _, file in ipairs(vim.fn.readdir(plugin_path, [[v:val =~ '\.lua$']])) do
  if file ~= "init.lua" then
    local name = file:gsub("%.lua$", "")
    local ok, err = pcall(require, "jon.plugins." .. name)
    if not ok then
      vim.notify("Error loading plugin config: " .. name .. "\n\n" .. err, vim.log.levels.ERROR)
    end
  end
end
