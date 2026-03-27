local cmp_nvim_lsp = require("cmp_nvim_lsp")
local capabilities = cmp_nvim_lsp.default_capabilities()

-- Lua Setup
vim.lsp.config("lua_ls", {
    capabilities = capabilities,
    settings = {Lua = {diagnostics = {globals = {"vim"}}}}
})

vim.lsp.config("clangd", {init_options = {fallbackFlags = {'--std=c++20'}}})

vim.lsp.enable('pyright')
vim.lsp.enable('lua_ls')
vim.lsp.enable("clangd")
vim.lsp.enable('jdtls')

local severity = vim.diagnostic.severity

vim.diagnostic.config({
    signs = {
        text = {
            [severity.ERROR] = "",
            [severity.WARN] = "",
            [severity.HINT] = "",
            [severity.INFO] = ""
        }
    }
})
