return {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        "nvim-tree/nvim-web-devicons",
        "folke/todo-comments.nvim",
    },
    config = function()
        local telescope = require("telescope")
        local actions = require("telescope.actions")
        local action_state = require("telescope.actions.state")

        telescope.setup({
            defaults = {
                path_display = { "smart" },
                mappings = {
                    i = {
                        ["<C-k>"] = actions.move_selection_previous,
                        ["<C-j>"] = actions.move_selection_next,
                    },
                },
            },
            pickers = {
                colorscheme = {
                    enable_preview = true,
                    attach_mappings = function(prompt_bufnr, map)
                        actions.select_default:replace(function()
                            local entry = action_state.get_selected_entry()
                            local name = entry.value

                            -- apply colorscheme
                            vim.cmd.colorscheme(name)

                            -- save colorscheme as new default
                            local colorscheme_file = vim.fn.stdpath("config") .. "/lua/jon/core/colorscheme.lua"
                            local file = io.open(colorscheme_file, "w")
                            if file then
                                file:write('return "' .. name .. '"\n')
                                file:close()
                            else
                                print("Failed to save colorscheme.")
                            end

                            -- vim.cmd([[
                            --     augroup ApplyColorschemeAfterTelescope
                            --         autocmd!
                            --         autocmd BufWinEnter * lua vim.cmd.colorscheme("]] .. name .. [[")
                            --     augroup end
                            -- ]])

                            -- close telescope buffer
                            actions.close(prompt_bufnr)

                            vim.cmd("colorscheme " .. name)
                        end)
                        return true
                    end,
                },
            },
        })

        telescope.load_extension("fzf")

        -- telescope keymaps
        local keymap = vim.keymap

        keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Fuzzy find files in cwd" })
        keymap.set("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Fuzzy find recent files" })
        keymap.set("n", "<leader>fs", "<cmd>Telescope live_grep<cr>", { desc = "Find string in cwd" })
        keymap.set("n", "<leader>fc", "<cmd>Telescope grep_string<cr>", { desc = "Find string under cursor in cwd" })
        keymap.set("n", "<leader>ft", "<cmd>TodoTelescope<cr>", { desc = "Find todos" })

        -- command to load all colorschemes prior to opening the colorscheme picker
        vim.api.nvim_create_user_command("MyColorscheme", function()
            local lazy_config = require("lazy.core.config")

            for _, plugin in pairs(lazy_config.plugins) do
                if plugin.lazy and not plugin._.loaded then
                    require("lazy").load({ plugins = { plugin.name } })
                end
            end

            require("telescope.builtin").colorscheme()
        end, {})

        -- keybinding to call it easily
        keymap.set("n", "<leader>tc", "<cmd>MyColorscheme<CR>", { desc = "Choose Colorscheme" })
    end,
}
