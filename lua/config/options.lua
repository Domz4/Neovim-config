vim.diagnostic.config({
    virtual_text = {prefix = "·", source = "if_many"},
    float = {
        source = "always" -- Or "bug"
    },
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true
})
