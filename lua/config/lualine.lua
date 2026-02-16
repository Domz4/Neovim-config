return function(_, opts)
    local trouble = require("trouble")

    -- 1. Create the Trouble component (LSP Context)
    local symbols = trouble.statusline({
        mode = "lsp_document_symbols",
        groups = {},
        title = false,
        filter = {range = true},
        format = "{kind_icon}{symbol.name:Normal}",
        hl_group = "lualine_c_normal"
    })

    -- 2. Create the Filename component (Relative Path)
    local filename = {
        "filename",
        path = 1, -- 1 = Relative path (lua/config/lualine.lua)
        file_status = true, -- Show modified/readonly icons
        symbols = {
            modified = " ●", -- Text to show when the file is modified.
            readonly = " 🔒", -- Text to show when the file is non-modifiable or readonly.
            unnamed = "[No Name]", -- Text to show for unnamed buffers.
            newfile = "[New]" -- Text to show for newly created file before first write
        }
    }

    -- 3. Ensure the sections table exists
    opts.sections = opts.sections or {}

    -- 4. Set the content of Section C (Middle Left)
    -- This puts: [ filename ] [ function_name ]
    opts.sections.lualine_c = {filename, {symbols.get, cond = symbols.has}}

    -- 5. Remove Winbar (since you don't want it)
    opts.winbar = nil
    opts.inactive_winbar = nil

    return opts
end
