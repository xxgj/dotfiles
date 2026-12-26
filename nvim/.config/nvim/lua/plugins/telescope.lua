-- See `:help telescope` and `:help telescope.setup()`
local telescope = require("telescope")
local tb = require("telescope.builtin")

local rg_hidden = { "--hidden", "--glob", "!**/.git/*" }

telescope.setup({
  defaults = {
    path_display = { "smart" },
  },
  pickers = {
    find_files = { find_command = vim.list_extend({ "rg", "--files" }, rg_hidden) },
    grep_string = { additional_args = rg_hidden },
    live_grep = { additional_args = rg_hidden },
    buffers = {
      mappings = {
        i = { ["<c-k>"] = require("telescope.actions").delete_buffer },
      },
    },
  },
})

pcall(telescope.load_extension, "fzf")

local maps = {
  { "<leader>l", tb.resume, "[L]ast picker" },
  { "<leader>?", tb.oldfiles, "[?] Recently opened files" },
  { "<leader><space>", tb.buffers, "[ ] Existing buffers" },
  { "<leader>sf", tb.find_files, "[S]earch [F]iles" },
  { "<leader>sh", tb.help_tags, "[S]earch [H]elp" },
  { "<leader>ht", tb.help_tags, "[H]elp [T]ags" },
  { "<leader>sw", tb.grep_string, "[S]earch current [W]ord" },
  { "<leader>sg", tb.live_grep, "[S]earch by [G]rep" },
  { "<leader>sd", tb.diagnostics, "[S]earch [D]iagnostics" },
  { "<leader>gs", tb.git_status, "[G]it [S]tatus" },
  { "<leader>gb", tb.git_branches, "[G]it [B]ranches" },
  { "<leader>gc", tb.git_commits, "[G]it [C]ommits" },
  { "<leader>gC", tb.git_bcommits, "[G]it buffer [C]ommits" },
  { "<leader>km", tb.keymaps, "[K]ey[M]aps" },
  {
    "<leader>/",
    function()
      tb.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({ winblend = 10, previewer = false }))
    end,
    "[/] Fuzzy search in current buffer",
  },
}

for _, m in ipairs(maps) do
  vim.keymap.set("n", m[1], m[2], { desc = m[3] })
end
