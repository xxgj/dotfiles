-- An after/ftplugin/java.lua replaces this setup.
if #vim.api.nvim_get_runtime_file("after/ftplugin/java.lua", false) > 0 then
    return
end

-- Java support is provided by nvim-jdtls (started per project).
local jdtls = vim.fn.exepath("jdtls")
if jdtls == "" then
    jdtls = vim.fs.joinpath(vim.fn.stdpath("data"), "jdt-language-server", "bin", "jdtls")
end

if vim.fn.executable(jdtls) == 0 then
    vim.notify("jdtls not found; Java LSP is disabled", vim.log.levels.WARN)
    return
end

local root_dir = vim.fs.root(0, { ".gradlew", ".git", "mvnw" }) or vim.fn.getcwd()

require("jdtls").start_or_attach({
    cmd = { jdtls },
    root_dir = root_dir,
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
    on_attach = function(client, bufnr)
        vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"

        local map = vim.keymap.set
        local opts = { buffer = bufnr, silent = true }
        map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, opts)
        map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, opts)
        map("n", "<leader>wl", function()
            print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
        end, opts)

        -- The global LspAttach handler skips jdtls for formatting.
        if client:supports_method("textDocument/formatting", bufnr) then
            local group = vim.api.nvim_create_augroup("JdtlsFormat_" .. bufnr, { clear = true })
            vim.api.nvim_create_autocmd("BufWritePre", {
                group = group,
                buffer = bufnr,
                callback = function()
                    vim.lsp.buf.format({ bufnr = bufnr, timeout_ms = 2000 })
                end,
            })
        end
    end,
})
