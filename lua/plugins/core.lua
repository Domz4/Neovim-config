return {
    {
        'nvim-telescope/telescope.nvim',
        version = '*',
        dependencies = {
            'nvim-lua/plenary.nvim',
            {'nvim-telescope/telescope-fzf-native.nvim', build = 'make'}
        },
        config = function() require("config.telescope") end
    }, {
        "ThePrimeagen/harpoon",
        branch = "harpoon2",
        config = function() require("config.harpoon") end

    },
    {
        "neovim/nvim-lspconfig",
        config = function() require('config/lspconfig') end
    }, {
        "mason-org/mason.nvim",
        opts = {
            ui = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗"
                }
            }
        }
    }, {
        "antosha417/nvim-lsp-file-operations",
        config = function() require("lsp-file-operations").setup() end
    }, {"folke/lazydev.nvim", opts = {}}, {
        "hrsh7th/cmp-nvim-lsp",
        event = {"BufReadPre", "BufNewFile"},
        config = function()
            local cmp_nvim_lsp = require("cmp_nvim_lsp")
            local capabilities = cmp_nvim_lsp.default_capabilities()
            vim.lsp.config("*", {capabilities = capabilities})
        end

    }, {
        "hrsh7th/nvim-cmp",
        event = "InsertEnter",
        dependencies = {
            "hrsh7th/cmp-buffer", -- Source for text in buffer
            "hrsh7th/cmp-path", -- Source for file system paths
            "hrsh7th/cmp-cmdline", -- Source for cmdline (:)
            "hrsh7th/cmp-nvim-lsp", -- Connects LSP to cmp
            "L3MON4D3/LuaSnip", -- Snippet engine
            "saadparwaiz1/cmp_luasnip", -- for autocompletion
            "rafamadriz/friendly-snippets", -- Useful snippets
            "onsails/lspkind.nvim" -- vs-code like pictograms
        },
        config = function() require("config.cmp") end
    }, {
        "stevearc/conform.nvim",
        event = {"BufReadPre", "BufNewFile"},
        config = function() require("config.conform") end
    }, {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            local configs = require("nvim-treesitter.configs")
            configs.setup({
                ensure_installed = {
                    "lua", "vim", "vimdoc", "javascript", "html", "python"
                },
                highlight = {enable = true},
                indent = {enable = true}
            })
        end
    }, {
        "stevearc/oil.nvim",
        config = function()
            require("oil").setup({
                keymaps = {["<C-r>"] = "actions.refresh"},

                view_options = {
                    -- Show files and directories that start with "."
                    show_hidden = true
                }

            })
        end

    }, {
        "folke/trouble.nvim",
        opts = {}, -- for default options, refer to the configuration section for custom setup.
        cmd = "Trouble",
        keys = {
            {
                "<leader>t",
                "<cmd>Trouble diagnostics toggle<cr>",
                desc = "Diagnostics (Trouble)"
            }, {
                "<leader>tt",
                "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
                desc = "Buffer Diagnostics (Trouble)"
            }, {
                "<leader>cs",
                "<cmd>Trouble symbols toggle focus=false<cr>",
                desc = "Symbols (Trouble)"
            }, {
                "<leader>cl",
                "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
                desc = "LSP Definitions / references / ... (Trouble)"
            }, {
                "<leader>xL",
                "<cmd>Trouble loclist toggle<cr>",
                desc = "Location List (Trouble)"
            }, {
                "<leader>xQ",
                "<cmd>Trouble qflist toggle<cr>",
                desc = "Quickfix List (Trouble)"
            }
        }
    }, {'sudormrfbin/cheatsheet.nvim'}, {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            -- your configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
        },
        keys = {
            {
                "<leader>?",
                function()
                    require("which-key").show({global = false})
                end,
                desc = "Buffer Local Keymaps (which-key)"
            }
        }
    }, {
        'nvim-lualine/lualine.nvim',
        dependencies = {'nvim-tree/nvim-web-devicons'},
        opts = require("config.lualine")
    }, {
        'windwp/nvim-autopairs',
        event = "InsertEnter",
        config = true
        -- use opts = {} for passing setup options
        -- this is equivalent to setup({}) function
    }, {
        "supermaven-inc/supermaven-nvim",
        lazy = false,
        config = function()
            require("supermaven-nvim").setup {
                keymaps = {
                    accept_suggestion = "<C-a>",
                    clear_suggestion = "<C-]>",
                    accept_word = "<C-j>"
                },
                color = {suggestion_color = "#444444", cterm = 244}
            }
        end
    }, {
        "ray-x/lsp_signature.nvim",
        event = "VeryLazy",
        opts = {},
        config = function(_, opts) require("lsp_signature").setup(opts) end
    }
}
