return {
  "stevearc/conform.nvim",
  dependencies = {
    "mason-org/mason.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  event = { "BufReadPre", "BufNewFile" },

  config = function()
    -- install formatters
    require("mason-tool-installer").setup({
      ensure_installed = {
        "stylua",
        "clang-format",
      },
    })

    require("conform").setup({
      formatters_by_ft = {
        lua = { "stylua" },
        c = { "clang-format" },
        cpp = { "clang-format" },
      },

      -- auto format on save
      format_on_save = {
        timeout_ms = 500,
      },
    })
  end,
}
