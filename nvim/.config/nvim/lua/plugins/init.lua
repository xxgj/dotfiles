-- Plugins are managed by the built-in vim.pack (Neovim 0.12+).
-- :lua vim.pack.update()  to update; lockfile is nvim-pack-lock.json next to init.lua.

local function gh(repo)
    return "https://github.com/" .. repo
end

-- Build hooks must be registered before vim.pack.add() so they fire on first install.
vim.api.nvim_create_autocmd("PackChanged", {
    group = vim.api.nvim_create_augroup("PackBuild", { clear = true }),
    callback = function(ev)
        local d = ev.data
        if d.spec.name == "telescope-fzf-native.nvim" and d.kind ~= "delete" and vim.fn.executable("make") == 1 then
            vim.system({ "make" }, { cwd = d.path }):wait()
        end
    end,
})

vim.pack.add({
    gh("nvim-lua/plenary.nvim"),
    gh("nvim-tree/nvim-web-devicons"),

    -- LSP
    gh("neovim/nvim-lspconfig"),
    { src = gh("j-hui/fidget.nvim"),             version = "legacy" },
    gh("mfussenegger/nvim-jdtls"),

    -- Completion
    gh("hrsh7th/nvim-cmp"),
    gh("hrsh7th/cmp-nvim-lsp"),
    gh("L3MON4D3/LuaSnip"),
    gh("saadparwaiz1/cmp_luasnip"),

    -- Navigation
    { src = gh("nvim-telescope/telescope.nvim"), version = "0.1.x" },
    gh("nvim-telescope/telescope-fzf-native.nvim"),
    gh("nvim-tree/nvim-tree.lua"),
    gh("smoka7/hop.nvim"),

    -- Editing / git / notes
    gh("lewis6991/gitsigns.nvim"),
    gh("windwp/nvim-autopairs"),
    { src = gh("vimwiki/vimwiki"), version = "dev" },
})

require("plugins.gitsigns")
require("plugins.telescope")
require("plugins.cmp")
require("plugins.tree")
require("plugins.misc")
