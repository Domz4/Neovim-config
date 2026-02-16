vim.g.mapleader = " "
vim.g.maplocalleader = " "

local km = vim.keymap.set

km("i", "jk", "<ESC>", {desc = "Exit insert mode with jk"})
km("i", "kj", "<ESC>", {desc = "Exit insert mode with jk"})
km("n", "<leader>sv", "<C-w>v", {desc = "Split window vertically"})
km("n", "<leader>sh", "<C-w>s", {desc = "Split window horizontally"})
-- clear search result
km("n", "<leader>ch", "<cmd> nohlsearch <CR>", {desc = "clear search result"})
km("n", "gl", "<cmd>lua vim.diagnostic.open_float()<CR>",
   {desc = "flaot lsp error"})

-- Movement
km("v", "<A-j>", ":m '>+1<CR>gv=gv", {desc = "Move selection down"})
km("v", "<A-k>", ":m '<-2<CR>gv=gv", {desc = "Move selection up"})
km("n", "<A-j>", ":m .+1<CR>==", {desc = "Move line down"})
km("n", "<A-k>", ":m .-2<CR>==", {desc = "Move line up"})

-- Yank whole file
km("n", "<leader>yy", ":%y+<CR>", {desc = "Yank whole file"})
km("n", "<leader>i", "<cmd>terminal<cr>", {desc = "Open terminal"})

-- Telescope keymaps 

km("n", "<leader>fa", "<cmd>Telescope find_files<cr>",
   {desc = "Fuzzy find files"})
km("n", "<leader>fw", "<cmd>Telescope live_grep<cr>",
   {desc = "Find string in project"})
km("n", "<leader>fb", "<cmd>Telescope buffers<cr>", {desc = "List open buffers"})
km("n", "<leader>ff", "<cmd>Telescope<cr>", {desc = "Open Telescope"})
km("n", "<leader>fj", "<cmd>Telescope file_browser<cr>", {desc = "File browser"})
km("n", "<leader>e", ":Telescope file_browser path=%:p:h select_buffer=true<CR>")
km("n", "<C-s>", "<cmd>w<cr>", {desc = "Save file"})

km("n", "<C-h>", "<C-w>h")
km("n", "<C-j>", "<C-w>j")
km("n", "<C-k>", "<C-w>k")
km("n", "<C-l>", "<C-w>l")

-- Normal Mode: <leader>/ to comment current line
km("n", "<leader>/", "gcc", {desc = "Toggle Comment", remap = true})

-- Visual Mode: <leader>/ to comment selection
km("v", "<leader>/", "gc", {desc = "Toggle Comment", remap = true})
km('t', '<Esc><Esc>', '<C-\\><C-n>', {desc = "Exit terminal mode"})

