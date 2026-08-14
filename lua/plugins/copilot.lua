return {
  "https://github.com/github/copilot.vim",
  init = function()
    vim.g.copilot_no_tab_map = true
  end,
  config = function()
    vim.api.nvim_set_keymap("i", "<C-j>", 'copilot#Accept("\\<CR>")', { silent = true, expr = true })
  end,
}
