return {
    -- vim.cmd([[colorscheme nightfly]])
    -- vim.cmd([[colorscheme nord]])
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

