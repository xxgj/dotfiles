-- Seed new vimwiki diary entries from the generator next to them.
vim.api.nvim_create_autocmd("BufNewFile", {
    group = vim.api.nvim_create_augroup("VimwikiDiaryTemplate", { clear = true }),
    pattern = "*/diary/*.wiki",
    desc = "Insert vimwiki diary template",
    callback = function()
        local file = vim.api.nvim_buf_get_name(0)
        if not file:match("/diary/%d%d%d%d%-%d%d%-%d%d%.wiki$") then
            return
        end
        local script = vim.fs.joinpath(vim.fs.dirname(file), "generate-template.py")
        if vim.fn.executable(script) == 0 then
            return
        end
        local lines = vim.fn.systemlist({ script, file })
        if vim.v.shell_error == 0 and #lines > 0 then
            vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
        end
    end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("YankHighlight", { clear = true }),
    callback = function()
        vim.hl.on_yank()
    end,
})

local function copy(text)
    vim.fn.setreg("*", text)
    vim.fn.setreg("+", text)
end

vim.api.nvim_create_user_command("L", function(cmd)
    local file = vim.fn.expand("%:p")
    local ref = cmd.line1 == cmd.line2 and ("@%s:%d "):format(file, cmd.line1)
        or ("@%s:%d-%d "):format(file, cmd.line1, cmd.line2)
    copy(ref)
end, { range = true, desc = "Get @file:lines for the LLM" })
