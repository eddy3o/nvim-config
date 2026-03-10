return {
  {
    "sainnhe/sonokai",
    priority = 1000,
    config = function()
      vim.g.sonokai_transparent_background = "1"
      vim.g.sonokai_enable_italic = "1"
      vim.g.sonokai_style = "shusia"

      vim.cmd.colorscheme("sonokai")

      vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
      vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
      vim.api.nvim_set_hl(0, "LineNr", { bg = "none" })
      vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })

      vim.api.nvim_set_hl(0, "BufferLineBackground", { bg = "none" })
      vim.api.nvim_set_hl(0, "BufferLineFill", { bg = "none" })
      vim.api.nvim_set_hl(0, "BufferLineBuffer", { bg = "none" })
      vim.api.nvim_set_hl(0, "BufferLineBufferVisible", { bg = "none" })
      vim.api.nvim_set_hl(0, "BufferLineBufferSelected", { bg = "none" })
      vim.api.nvim_set_hl(0, "BufferLineBufferSelected", { bg = "none" })

      vim.api.nvim_set_hl(0, "TabLine", { bg = "none" })
      vim.api.nvim_set_hl(0, "TabLineFill", { bg = "none" })
      vim.api.nvim_set_hl(0, "TabLineSel", { bg = "none" })
    end,
  },
}
