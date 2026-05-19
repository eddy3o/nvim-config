return {
  -- Mason con los nombres actualizados
  { "mason-org/mason.nvim", opts = {} },
  { "mason-org/mason-lspconfig.nvim", opts = { ensure_installed = { "pylsp" } } },

  -- Configuración de pylsp para ignorar E501 y aumentar maxLineLength
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pylsp = {
          settings = {
            pylsp = {
              plugins = {
                pycodestyle = {
                  ignore = { "E501" },
                  maxLineLength = 120, -- ← Límite aumentado a 120 caracteres
                },
                flake8 = {
                  ignore = { "E501" },
                  maxLineLength = 120, -- ← También para flake8
                },
              },
            },
          },
        },
      },
    },
  },
}
