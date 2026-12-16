vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Diagnostic
vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Show diagnostic error message' })
vim.keymap.set('n', '<leader>n', vim.diagnostic.goto_next, { desc = 'Go to next diagnostic message' })
vim.keymap.set('n', '<leader>N', vim.diagnostic.goto_prev, { desc = 'Go to previous diagnostic message' })

-- Autocmp
vim.keymap.set('i', '<Tab>', function()
  if vim.fn.pumvisible() == 1 then
    return '<C-n>'
  end
  return '<Tab>'
end, { expr = true, desc = 'Next completion item or insert tab' })

vim.keymap.set('i', '<Enter>', function()
  if vim.fn.pumvisible() == 1 then
    return '<C-y>'
  end
  return '<Enter>'
end, { expr = true, desc = 'Accept completion' })


-- Windows
vim.keymap.set("n","<C-,>","<C-w>>")
vim.keymap.set("n","<C-.>","<C-w><")

-- Tabs
vim.keymap.set("n","<leader>t",":tabnew<CR>")

-- Oil
vim.keymap.set("n", "<leader><leader>", vim.cmd.Oil)
vim.keymap.set("n", "<leader>s", function()
  if #vim.api.nvim_list_wins() % 2 == 0 then
    return "<cmd>split<CR><cmd>Oil<CR>"
  end
  return "<cmd>vsplit<CR><cmd>Oil<CR>"
end, { expr = true, desc = "Split with Oil" })

-- Persistence
vim.keymap.set("n", "<leader>l", function() require("persistence").load({ last = true }) end)
-- vim.keymap.set("n", "<leader>qs", function() require("persistence").load() end)
-- vim.keymap.set("n", "<leader>qS", function() require("persistence").select() end)
-- vim.keymap.set("n", "<leader>qd", function() require("persistence").stop() end)
