local ok_cmp, cmp = pcall(require, "cmp")
if not ok_cmp then
    return
end

local ok_luasnip, luasnip = pcall(require, "luasnip")
if not ok_luasnip then
    return
end

local ok_lspkind, lspkind = pcall(require, "lspkind")
if not ok_lspkind then
    vim.notify("Failed to load lspkind", vim.log.levels.WARN)
end

pcall(function()
    require("luasnip.loaders.from_vscode").lazy_load()
end)

cmp.setup({
    completion = {
        completeopt = "menu,menuone,preview,noselect",
    },
    snippet = { -- configure how nvim-cmp interacts with snippet engine
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end,
    },
    mapping = cmp.mapping.preset.insert({
        ["<C-k>"] = cmp.mapping.select_prev_item(), -- previous suggestion
        ["<C-j>"] = cmp.mapping.select_next_item(), -- next suggestion
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete(), -- show completion suggestions
        ["<C-e>"] = cmp.mapping.abort(), -- close completion window
        ["<CR>"] = cmp.mapping.confirm({ select = false }),
    }),
    -- sources for autocompletion
    sources = cmp.config.sources({
        { name = "copilot" },
        { name = "nvim_lsp" },
        { name = "luasnip" }, -- snippets
        { name = "buffer" }, -- text within current buffer
        { name = "path" }, -- file system paths
        -- { name = "codecompanion" }, -- (alternate) LLM completions,
    }),

    -- configure lspkind for vs-code like pictograms in completion menu
    formatting = {
        format = lspkind and lspkind.cmp_format({
            maxwidth = 50,
            ellipsis_char = "...",
        }) or nil,
    },
})
