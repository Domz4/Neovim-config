-- You don't need to set any of these options.
-- IMPORTANT!: this is only a showcase of how you can set default options!
require("telescope").setup {
    extensions = {
        file_browser = {
            theme = "ivy",
            -- disables netrw and use telescope-file-browser in its place
            hijack_netrw = true,
            mappings = {
                ["i"] = {
                    -- your custom insert mode mappings
                },
                ["n"] = {
                    -- your custom normal mode mappings
                }
            }
        }
    },
    pickers = {
        colorscheme = {
            enable_preview = true,
            ignore_builtins = true -- Optional: ignores default vim themes
        }
    }
}
-- To get telescope-file-browser loaded and working with telescope,
-- you need to call load_extension, somewhere after setup function:
require("telescope").load_extension "file_browser"

local harpoon = require('harpoon')
harpoon:setup({})

-- basic telescope configuration
local conf = require("telescope.config").values
local function toggle_telescope(harpoon_files)
    local file_paths = {}
    for _, item in ipairs(harpoon_files.items) do
        table.insert(file_paths, item.value)
    end

    require("telescope.pickers").new({}, {
        prompt_title = "Harpoon",
        finder = require("telescope.finders").new_table({results = file_paths}),
        previewer = conf.file_previewer({}),
        sorter = conf.generic_sorter({})
    }):find()
end

vim.keymap.set("n", "<leader>h",
               function() toggle_telescope(harpoon:list()) end,
               {desc = "Open harpoon window"})

local actions = require('telescope.actions')
local action_state = require('telescope.actions.state')

-- Define the function to select and save the theme
local function theme_switcher()
    require('telescope.builtin').colorscheme({
        -- Enable live preview as you scroll
        enable_preview = true,

        -- Customize the specific behavior when you press ENTER
        attach_mappings = function(prompt_bufnr, map)

            -- Replace the default "Select" action
            actions.select_default:replace(function()
                local selection = action_state.get_selected_entry()
                local theme_name = selection.value

                -- 1. Close the Telescope window
                actions.close(prompt_bufnr)

                -- 2. Set the theme for the current session
                vim.cmd.colorscheme(theme_name)

                -- 3. Write the choice to the persistence file
                local config_path = vim.fn.stdpath('config')
                local file_path = config_path .. "/lua/current_theme.lua"

                local file = io.open(file_path, "w")
                if file then
                    file:write('vim.cmd.colorscheme("' .. theme_name .. '")')
                    file:close()
                    print("Saved theme: " .. theme_name)
                else
                    print("Error: Could not save theme to " .. file_path)
                end
            end)

            return true
        end
    })
end

-- Create a user command so you can type :ThemeSwitcher
vim.api.nvim_create_user_command("ThemeSwitcher", theme_switcher, {})

-- Map it to a key (e.g., <leader>th)
vim.keymap
    .set('n', '<leader>th', theme_switcher, {desc = "Switch & Save Theme"})
