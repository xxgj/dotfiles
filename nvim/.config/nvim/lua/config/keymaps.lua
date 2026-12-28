local map = vim.keymap.set
local silent = { silent = true }

-- Diagnostics ([d / ]d are Neovim defaults)
map("n", "<leader>d", vim.diagnostic.open_float, { silent = true, desc = "[D]iagnostic float" })

-- Save on <Esc>. A terminal sends the same byte for <C-[> and <Esc>, so this fires on every Esc.
map("n", "<C-[>", "<Cmd>nohlsearch | write<CR>", silent)
map("i", "<C-[>", "<Esc><Cmd>nohlsearch | write<CR>", silent)

-- Copy file path / name to the clipboard
map("n", "<leader>yr", function() vim.fn.setreg("+", vim.fn.expand("%:.")) end, { desc = "Copy relative path" })
map("n", "<leader>yp", function() vim.fn.setreg("+", vim.fn.expand("%:p")) end, { desc = "Copy absolute path" })
map("n", "<leader>yn", function() vim.fn.setreg("+", vim.fn.expand("%:t:r")) end, { desc = "Copy file name" })

map("n", "<leader>t", [[<Cmd>VimwikiToggleListItem<CR>]], { silent = true, desc = "Toggle vimwiki list item" })
map("n", "<leader>sr", "<Cmd>wa | restart<CR>", { silent = true, desc = "Save all and restart" })
map("n", "<leader>q", "<Cmd>wa | xa!<CR>", { silent = true, desc = "Save all and quit" })
map("n", "<C-s>", "<C-6>", silent)

-- * without jumping (simpler vim-asterisk).
-- https://stackoverflow.com/questions/4256697/vim-search-and-highlight-but-do-not-jump
map("n", "gh", "m`<Cmd>keepjumps normal! *``<CR>", { desc = "Highlight word without jumping" })

-- Terminals
map({ "n", "i" }, "<C-t>", "<Esc><Cmd>bfirst<CR><Cmd>startinsert<CR>", silent)
map("t", "<A-q>", "<C-\\><C-n>", silent)
map("t", "<C-s>", "<C-\\><C-n><C-6>", silent)
for lhs, cmd in pairs({
    ["<A-j>"] = "belowright terminal",
    ["<A-l>"] = "rightbelow vertical terminal",
    ["<A-t>"] = "tabnew | terminal",
}) do
    -- :terminal would swallow a trailing "| startinsert" as part of its shell command.
    map({ "n", "t" }, lhs, "<Cmd>" .. cmd .. "<CR><Cmd>startinsert<CR>", silent)
end

-- <A-a>/<A-s>/<A-d>: go to tab 1/2/3; tabs 2 and 3 are terminals, created on demand.
for lhs, n in pairs({ ["<A-a>"] = 1, ["<A-s>"] = 2, ["<A-d>"] = 3 }) do
    map({ "n", "t" }, lhs, function()
        if n == 1 or vim.fn.tabpagenr("$") >= n then
            vim.cmd(n .. "tabnext")
        else
            vim.cmd("tablast | tabnew | terminal")
        end
        if n > 1 then
            vim.cmd("startinsert")
        end
    end)
end

-- <A-r>: view Claude Code's last response in a tab. From its terminal, run /copy first to refresh the file.
local claude_response = "/tmp/claude-" .. vim.uv.getuid() .. "/response.md"
map({ "n", "t" }, "<A-r>", function()
    if vim.bo.buftype == "terminal" then
        local job = vim.bo.channel
        vim.fn.chansend(job, "/copy")
        vim.fn.chansend(job, "\r")
    end
    vim.cmd("tablast | tab drop " .. claude_response)
    vim.cmd("checktime")
end, { desc = "Open Claude [R]esponse" })
