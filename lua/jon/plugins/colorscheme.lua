return {
    {
        "bluz71/vim-moonfly-colors",
        name = "moonfly",
        lazy = true,
    },
    {
        "bluz71/vim-nightfly-colors",
        name = "nightfly",
        lazy = true,
    },
    {
        "shaunsingh/nord.nvim",
        name = "nord",
        lazy = true,
    },
    {
        "rebelot/kanagawa.nvim",
        name = "kanagawa",
        lazy = true,
    },
    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = true,
    },
    {
        "catppuccin/nvim",
        name = "catppuccin",
        lazy = true,
    },
    {
        "folke/tokyonight.nvim",
        name = "tokyonight",
        lazy = true,
        style = "night",
    },
    {
        "ellisonleao/gruvbox.nvim",
        name = "gruvbox",
        lazy = true,
        opts = {
            contrast = "hard",
            transparent_mode = true,
        },
        config = function()
            vim.g.gruvbox_contrast_dark = "hard"
        end,
    },
    {
        "samharju/synthweave.nvim",
        lazy = false, -- make sure we load this during startup if it is your main colorscheme
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("synthweave")
            -- transparent version
            -- vim.cmd.colorscheme("synthweave-transparent")
        end,
    },
}
