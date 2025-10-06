return {
    "linux-cultist/venv-selector.nvim",
    dependencies = {
        "neovim/nvim-lspconfig",
        "mfussenegger/nvim-dap",
        "mfussenegger/nvim-dap-python",
        { "nvim-telescope/telescope.nvim", branch = "0.1.x", dependencies = { "nvim-lua/plenary.nvim" } },
    },
    lazy = false,
    branch = "regexp",
    -- ---@type venv-selector.Config
    opts = {
        name = ".venv",
        search_workspace = true,
        search_venv_managers = { "uv", "venv", "poetry", "pipenv" },
        auto_refresh = true,
        notify_user_on_activate = true,
    },
    keys = {
        { "<leader>vs", "<cmd>VenvSelect<cr>", desc = "Select VirtualEnv" },
        { "<leader>vc", "<cmd>VenvSelectCached<cr>", desc = "Select Cached Venv" },
    },
    event = "BufReadPre",
}
