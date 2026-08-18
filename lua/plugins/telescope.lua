return {
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8", -- Use the latest stable version
    dependencies = { "nvim-lua/plenary.nvim" },
    init = function()
      local ok, parsers = pcall(require, "nvim-treesitter.parsers")
      if ok and not parsers.ft_to_lang then
        parsers.ft_to_lang = function(ft)
          return vim.treesitter.language.get_lang(ft) or ft
        end
      end

      if package.loaded["nvim-treesitter.configs"] or package.preload["nvim-treesitter.configs"] then
        return
      end

      package.preload["nvim-treesitter.configs"] = function()
        local modules = {
          highlight = {
            additional_vim_regex_highlighting = false,
          },
        }

        return {
          get_module = function(name)
            return modules[name] or {}
          end,
          is_enabled = function(name, lang, bufnr)
            if name ~= "highlight" or not lang or lang == "" then
              return false
            end

            return pcall(vim.treesitter.get_parser, bufnr, lang)
          end,
        }
      end
    end,
    opts = {
      defaults = {
        preview = {
          treesitter = false,
        },
      },
    },
  },
}
