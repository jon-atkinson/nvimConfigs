return {
    "williamboman/mason.nvim",
    dependencies = {
        { "williamboman/mason-lspconfig.nvim", version = "*" },
        "WhoIsSethDaniel/mason-tool-installer.nvim",
    },
    config = function()
        -- enable mason and configure icons
        require("mason").setup({
            ui = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗",
                },
            },
        })

        require("mason-registry").refresh(function()
            local registry = require("mason-registry")
            local tools = {
                "black",
                "clangd",
                "eslint_d",
                "gofumpt",
                "gopls",
                "html-lsp",
                "isort",
                "lua-language-server",
                "prettier",
                "pylint",
                "pyright",
                "ruff",
                "rust-analyzer",
                "sqlls",
                "stylua",
                "taplo",
                "ts_ls",
            }

            for _, pkg_name in ipairs(tools) do
                local ok, pkg = pcall(registry.get_package, pkg_name)
                if ok and not pkg:is_installed() then
                    pkg:install()
                end
            end
        end)
    end,
}
