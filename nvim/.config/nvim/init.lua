-- Leader must be set before any plugin or keymap references <leader>.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("plugins")
require("config.lsp")
require("config.keymaps")
require("config.autocmds")

-- Last, so it can override anything above.
if #vim.api.nvim_get_runtime_file("lua/work.lua", false) > 0 then
    require("work")
end
