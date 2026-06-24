vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.g.mapleader= " "

vim.api.nvim_create_autocmd("FileType", {
  pattern = "solidity",
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = true
  end,
})

vim.keymap.set("n", "<Esc>", ":noh<CR>", { silent = true })
vim.opt.number = true
vim.opt.relativenumber = true
vim.keymap.set("n", "<leader>rw", function() local w=vim.fn.expand("<cword>"); vim.ui.input({prompt="Rename "..w.." → "}, function(n) if n and #n>0 then vim.cmd("%s/\\<"..w.."\\>/"..n.."/gc") end end) end, { desc = "Rename word (file, confirm)" })
vim.keymap.set("n", "<leader>rW", function() local w=vim.fn.expand("<cword>"); vim.ui.input({prompt="Rename "..w.." → "}, function(n) if n and #n>0 then vim.cmd("%s/\\<"..w.."\\>/"..n.."/g") end end) end, { desc = "Rename word (file, no confirm)" })
vim.keymap.set("n", "<BS>", "<C-o>", { desc = "Go back" })
vim.keymap.set("n", "<S-BS>", "<C-i>", { desc = "Go forward" })
vim.keymap.set("n", "<leader>t", function()
  vim.cmd("!npx hardhat test")
end, { desc = "Run hardhat tests" })


vim.keymap.set("n", "<leader>rr", function()
  vim.cmd("w")
  vim.cmd("botright 8split | terminal cargo run")
end)

vim.diagnostic.config({
  update_in_insert = false,  -- don’t run diagnostics while typing
})

