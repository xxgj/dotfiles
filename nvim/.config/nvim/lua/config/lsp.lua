vim.lsp.log.set_level("off")

-- Applied to every server enabled via vim.lsp.enable(). Per-server settings live in lsp/<name>.lua.
-- (jdtls is started by nvim-jdtls, not vim.lsp.enable, so ftplugin/java.lua passes these itself.)
vim.lsp.config("*", {
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

-- Buffer-local keymaps for any client that attaches, including jdtls and none-ls.
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
    callback = function(ev)
        local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, silent = true, desc = desc })
        end

        map("gD", vim.lsp.buf.declaration, "Go to declaration")
        map("gd", vim.lsp.buf.definition, "Go to definition")
        map("K", vim.lsp.buf.hover, "Hover")
        map("gi", vim.lsp.buf.implementation, "Go to implementation")
        map("<C-k>", vim.lsp.buf.signature_help, "Signature help")
        map("<leader>D", vim.lsp.buf.type_definition, "Type definition")
        map("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")
        map("<leader>ca", vim.lsp.buf.code_action, "[C]ode [A]ction")
        map("<leader>f", function()
            vim.lsp.buf.format()
        end, "[F]ormat")
        map("gr", function()
            require("telescope.builtin").lsp_references({ show_line = false })
        end, "References")

        -- Auto format on save. jdtls is handled by ftplugin/java.lua, so skip it
        -- here to avoid formatting twice. Clearing the group per buffer keeps a
        -- single BufWritePre autocmd when several formatting clients attach.
        local client = vim.lsp.get_client_by_id(ev.data.client_id)

        if not client or client.name == "jdtls" or vim.g.format_on_save == false then
            return
        end

        local group = vim.api.nvim_create_augroup(
            "UserLspFormat_" .. ev.buf,
            { clear = true }
        )

        vim.api.nvim_create_autocmd("BufWritePre", {
            group = group,
            buffer = ev.buf,
            callback = function()
                vim.lsp.buf.format({
                    bufnr = ev.buf,
                    timeout_ms = 2000,
                    filter = function(c)
                        return c.name ~= "jdtls"
                            and c:supports_method("textDocument/formatting", ev.buf)
                    end,
                })
            end,
        })
    end,
})

vim.lsp.enable({ "pyright", "ruff", "tsc", "clangd", "lua_ls", "rust_analyzer" })
