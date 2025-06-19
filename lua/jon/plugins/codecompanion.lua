return {
    "olimorris/codecompanion.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
        "hrsh7th/nvim-cmp",
    },
    opts = {
        strategies = {
            -- Change the default chat adapter
            chat = { adapter = "qwen" },
            inline = { adapter = "qwen" },
        },
        adapters = {
            qwen = function()
                return require("codecompanion.adapters").extend("ollama", {
                    name = "qwen",
                    schema = {
                        model = {
                            default = "qwen2.5-coder:7b",
                        },
                    },
                })
            end,
            copilot = function()
                return require("codecompanion.adapters").extend("copilot", {
                    name = "copilot",
                })
            end,
        },
        opts = {
            log_level = "DEBUG",
        },
        display = {
            diff = {
                enabled = true,
                close_chat_at = 240, -- Close an open chat buffer if the total columns of your display are less than...
                layout = "vertical", -- vertical|horizontal split for default provider
                opts = { "internal", "filler", "closeoff", "algorithm:patience", "followwrap", "linematch:120" },
                provider = "default", -- default|mini_diff
            },
        },
    },
    config = {
        vim.keymap.set({ "n", "v" }, "<C-a>", "<cmd>CodeCompanionActions<cr>", { noremap = true, silent = true }),
        vim.keymap.set(
            { "n", "v" },
            "<LocalLeader>a",
            "<cmd>CodeCompanionChat Toggle<cr>",
            { noremap = true, silent = true }
        ),
        vim.keymap.set("v", "ga", "<cmd>CodeCompanionChat Add<cr>", { noremap = true, silent = true }),
        vim.cmd([[cab cc CodeCompanion]]),
    },
}
