local opt = vim.opt

opt.termguicolors = true -- Essential for pretty colorschemes
opt.background = "dark"

opt.relativenumber = true -- Great for jumping lines
opt.number = true -- Show absolute line number on current line
opt.tabstop = 4 -- 4 spaces for tabs
opt.shiftwidth = 4
opt.expandtab = true -- Convert tabs to spaces
opt.cursorline = true -- Highlight current line
opt.clipboard = "unnamedplus"
opt.laststatus = 3
opt.undofile = true
opt.hidden = true

-- load plugins after options
require("config.options")
require("config.keymaps")
require("config.lazy")

local status_ok, _ = pcall(require, "current_theme")
if not status_ok then vim.cmd.colorscheme("evening") end
