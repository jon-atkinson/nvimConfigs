return {
    {
        "bluz71/vim-nightfly-colors",
        name = "nightfly",
        lazy = false,
        priority = 1000,
    },
    {
        "shaunsingh/nord.nvim",
        name = "nord",
        lazy = true,
    },
    {
        "rebelot/kanagawa.nvim",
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
            vim.cmd("colorscheme gruvbox")
        end,
    },
}
