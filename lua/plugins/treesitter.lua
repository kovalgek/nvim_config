return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  lazy = false,

  config = function()
    -- ensure parsers are installed
    require("nvim-treesitter").install({
      "lua",
      "javascript",
      "typescript",
      "python",
      "rust",
      "toml",
      "go",
      "gomod",
      "gowork",
      "gosum"
    })

    -- enable treesitter highlighting
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}


