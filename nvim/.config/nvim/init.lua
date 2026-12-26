-- Leader must be set before any plugin or keymap references <leader>.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("plugins")
require("config.lsp")
require("config.keymaps")
require("config.autocmds")
