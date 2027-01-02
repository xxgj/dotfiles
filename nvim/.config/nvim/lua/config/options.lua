-- See `:help vim.o`

vim.o.cursorline = true
vim.o.cursorcolumn = true

vim.o.number = true
vim.o.relativenumber = true

vim.o.clipboard = "unnamedplus"

vim.o.breakindent = true
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

vim.o.undofile = true

-- Case insensitive searching unless \C or a capital letter in the search
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.updatetime = 250
vim.o.signcolumn = "yes"

vim.o.termguicolors = true
vim.o.background = "light"
vim.cmd.colorscheme("wildcharm")

-- Number tabs to match the <A-1>..<A-9> keymaps.
function _G.numbered_tabline()
    local current = vim.fn.tabpagenr()
    local line = ""
    for n = 1, vim.fn.tabpagenr("$") do
        local buf = vim.fn.tabpagebuflist(n)[vim.fn.tabpagewinnr(n)]
        local name = vim.fn.fnamemodify(vim.fn.bufname(buf), ":t"):gsub("^%d+:", ""):gsub("%%", "%%%%")
        line = line
            .. (n == current and "%#TabLineSel#" or "%#TabLine#")
            .. ("%%%dT [%d] %s "):format(n, n, name ~= "" and name or "[No Name]")
    end
    return line .. "%#TabLineFill#%T"
end
vim.o.tabline = "%!v:lua.numbered_tabline()"

vim.o.completeopt = "menuone,noselect"

vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldlevelstart = 99

vim.o.belloff = "error,esc,cursor,backspace,showmatch,operator,ex"

-- Vimwiki reads these when its plugin/ file is sourced, so they must exist first.
vim.g.vimwiki_list = { { path = "~/projects/wiki" } }
vim.g.vimwiki_url_maxsave = 0
