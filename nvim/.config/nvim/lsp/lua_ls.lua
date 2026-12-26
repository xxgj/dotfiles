-- Merged on top of nvim-lspconfig's lsp/lua_ls.lua.
return {
    settings = {
        Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            telemetry = { enable = false },
        },
    },
}
