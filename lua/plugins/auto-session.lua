return {
  "rmagatti/auto-session",
  dependencies = { "nvim-telescope/telescope.nvim" },
  config = function()
    require("auto-session").setup({
      auto_restore_enabled = true,
      auto_save_enabled = true,
      suppress_dirs = { "~/", "~/Downloads", "/" },
    })
  end
}

