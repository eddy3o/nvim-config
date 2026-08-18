return {
  "nvimdev/dashboard-nvim",
  lazy = false,
  dependencies = { "amansingh-afk/milli.nvim" },
  init = function()
    local group = vim.api.nvim_create_augroup("dashboard_clean_reopen", { clear = true })

    local function is_empty_normal_buffer(buf)
      return vim.api.nvim_buf_is_valid(buf)
        and vim.api.nvim_buf_get_name(buf) == ""
        and vim.bo[buf].buftype == ""
        and vim.api.nvim_buf_line_count(buf) == 1
        and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""
    end

    local function is_real_buffer(buf)
      return vim.api.nvim_buf_is_valid(buf)
        and vim.bo[buf].buflisted
        and vim.bo[buf].buftype == ""
        and vim.bo[buf].filetype ~= "dashboard"
        and vim.api.nvim_buf_get_name(buf) ~= ""
    end

    local function reopen_dashboard_if_needed()
      if vim.bo.filetype == "dashboard" then
        return
      end

      local real_buffers = vim.tbl_filter(is_real_buffer, vim.api.nvim_list_bufs())
      if #real_buffers > 0 then
        return
      end

      local current_buf = vim.api.nvim_get_current_buf()
      if is_empty_normal_buffer(current_buf) then
        vim.cmd("Dashboard")
      end
    end

    vim.api.nvim_create_autocmd({ "BufDelete", "BufWipeout" }, {
      group = group,
      desc = "Show dashboard when the last real buffer closes",
      callback = function()
        vim.schedule(reopen_dashboard_if_needed)
      end,
    })
  end,

  opts = function()
    local splash = require("milli").load({ splash = "tako" })

    return {
      theme = "doom",
      hide = {
        statusline = false,
      },
      config = {
        header = splash.frames[1], -- seed header with frame 0
        center = {
          { icon = "  ", desc = "Find", key = "f", action = "Telescope find_files" },
          { icon = "  ", desc = "Tree", key = "e", action = "lua Snacks.explorer()" },
          { icon = "  ", desc = "Lazy", key = "l", action = "Lazy" },
          { icon = "  ", desc = "Quit", key = "q", action = "qa" },
        },
      },
    }
  end,
  config = function(_, opts)
    require("dashboard").setup(opts)
    require("milli").dashboard({ splash = "tako", loop = true })

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "dashboard",
      callback = function()
        vim.opt_local.colorcolumn = "" -- Kills vertical color bars
        vim.opt_local.signcolumn = "no" -- Kills left side git status tracks
        vim.opt_local.list = false -- Removes tab/space tracking markers
        vim.opt_local.cursorcolumn = false -- Kills active crosshair columns

        pcall(function()
          vim.b.snacks_indent = false
        end)
      end,
    })
  end,
}
