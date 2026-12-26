-- Small plugins that need only a setup call.

require("nvim-autopairs").setup({})

require("fidget").setup()

require("hop").setup({ keys = "etovxqpdygfblzhckisuran" })
vim.keymap.set("", "s", function()
    require("hop").hint_char1()
end, { desc = "Hop to char" })
