-- See `:help gitsigns.txt`
require("gitsigns").setup({
    signs = {
        add = { text = "+" },
        change = { text = "~" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
    },
    on_attach = function(bufnr)
        local gs = require("gitsigns")

        local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map("n", "]c", function()
            if vim.wo.diff then
                vim.cmd.normal({ "]c", bang = true })
            else
                gs.nav_hunk("next")
            end
        end, "Next hunk")

        map("n", "[c", function()
            if vim.wo.diff then
                vim.cmd.normal({ "[c", bang = true })
            else
                gs.nav_hunk("prev")
            end
        end, "Previous hunk")

        map({ "o", "x" }, "ih", gs.select_hunk, "Hunk text object")

        -- Was <leader>d, which shadowed the diagnostic float in every git buffer.
        map("n", "<leader>gd", "<Cmd>vert Gitsigns diffthis<CR>", "[G]it [D]iff")
        map("n", "<leader>a", gs.stage_hunk, "Stage hunk")
        map("n", "<leader>u", gs.undo_stage_hunk, "Undo last stage")

        map("n", "<leader>b", function()
            for _, win in ipairs(vim.api.nvim_list_wins()) do
                local buf = vim.api.nvim_win_get_buf(win)
                if vim.bo[buf].filetype == "gitsigns-blame" then
                    if not pcall(vim.api.nvim_win_close, win, true) then
                        pcall(vim.api.nvim_buf_delete, buf, {})
                    end
                    return
                end
            end
            gs.blame()
        end, "Toggle [B]lame")
    end,
})
