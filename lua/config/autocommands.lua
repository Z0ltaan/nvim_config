vim.api.nvim_create_autocmd('BufEnter', {
  desc = 'Set indents and no comment on new line',
  callback = function()
    vim.opt.formatoptions:remove { 'r', 'o' }
    vim.o.shiftwidth = 2
    vim.o.expandtab = true
    vim.o.tabstop = 2
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'help',
  command = 'wincmd L',
})

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- vim.api.nvim_create_autocmd("BufLeave", {
--   callback = function()
--     if vim.bo.buftype == "" and vim.fn.expand("%") == "" and vim.api.nvim_buf_get_name(0) == "" and not vim.bo.modified then
--       vim.schedule(function()
--         if vim.api.nvim_buf_is_valid(0) then
--           vim.cmd("bd " .. vim.api.nvim_get_current_buf())
--         end
--       end)
--     end
--   end,
-- })

-- nvim.api.nvim_create_autocmd ''
