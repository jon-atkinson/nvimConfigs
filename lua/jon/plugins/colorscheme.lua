return {
    { "bluz71/vim-nightfly-colors", name = "nightfly", lazy = false, priority = 1000 },
    { "shaunsingh/nord.nvim", name = "nord", lazy = false, priority = 1000 },
    { "folke/tokyonight.nvim", name = "tokyonight", lazy = false, priority = 1000 },
    { "rebelot/kanagawa.nvim", lazy = false, priority = 1000, opts = {} },
    { "rose-pine/neovim", name = "rose-pine" },
    {
        'ellisonleao/gruvbox.nvim',
        priority = 1000,
        opts = {
            contrast = 'hard',
            transparent_mode = true,
        },
        config = function()
            vim.g.gruvbox_contrast_dark = 'hard'
            vim.cmd('colorscheme gruvbox')
        end,
    },
}

