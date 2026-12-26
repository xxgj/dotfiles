local HEIGHT_RATIO = 0.8
local WIDTH_RATIO = 0.8

require("nvim-tree").setup({
  view = {
    float = {
      enable = true,
      open_win_config = function()
        local screen_w = vim.o.columns
        local screen_h = vim.o.lines - vim.o.cmdheight
        local window_w = screen_w * WIDTH_RATIO
        local window_h = screen_h * HEIGHT_RATIO
        return {
          border = "rounded",
          relative = "editor",
          row = (vim.o.lines - window_h) / 2 - vim.o.cmdheight,
          col = (screen_w - window_w) / 2,
          width = math.floor(window_w),
          height = math.floor(window_h),
        }
      end,
    },
    width = function()
      return math.floor(vim.o.columns * WIDTH_RATIO)
    end,
    relativenumber = true,
  },
  filters = {
    custom = { "^.git$" },
  },
  update_focused_file = {
    enable = true,
  },
  git = {
    show_on_dirs = false,
  },
})

vim.keymap.set("n", "<C-j>", "<Cmd>NvimTreeToggle<CR>", { silent = true })
vim.keymap.set("t", "<C-j>", "<C-\\><C-n><Cmd>NvimTreeToggle<CR>", { silent = true })
