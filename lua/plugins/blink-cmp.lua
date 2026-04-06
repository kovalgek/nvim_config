return {
  "saghen/blink.cmp",
  dependencies = {
    "L3MON4D3/LuaSnip",
    "rafamadriz/friendly-snippets",
  },
  config = function()
    require("luasnip.loaders.from_vscode").lazy_load()

    require("blink.cmp").setup({
      keymap = {
        preset = "default",
        ["<CR>"] = { "accept", "fallback" },
      },

      sources = {
        default = { "lsp", "snippets", "path", "buffer" },
      },
    })
  end,
}

