return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",

  init = function() 
    vim.g.neo_tree_remove_legacy_commands = 1
  end, 
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
    "MunifTanjim/nui.nvim",
    -- "3rd/image.nvim", -- Optional image support in preview window: See `# Preview Mode` for more information
  },
  config = function()
    require("neo-tree").setup({
      close_if_last_window = false,
    })
    vim.keymap.set('n', '<C-n>', ':Neotree filesystem reveal left<CR>', {})
    vim.keymap.set("n", "<leader>e", "<cmd>Neotree focus<cr>", { desc = "Focus Neo-tree" })
    vim.keymap.set("n", "<leader>w", "<cmd>wincmd p<cr>", { desc = "Back to previous window" })
  end,
}
