local km = vim.keymap

-- Common
km.set('n', '<C-s>', ':w<CR>', { desc = "Save buffer" })
km.set('n', '<C-q>', ':q<CR>', { desc = "Quit Neovim" })
km.set('n', '<Leader>e', ':Explore<CR>', { desc = "Open explorer" })
km.set('n', '<Esc>', '<cmd>nohlsearch<CR><Esc>', { desc = 'Clear search highlight' })

km.set('n', '<Leader>bc', ':bdelete %<CR>', { desc = "Close buffer" })
km.set('n', '<Leader>bb', ':buffers<CR>', { desc = "Buffer list" })

-- System clipboard
km.set('n', '<Leader>p', '<C-r>+', { desc = "Paste from clipboard" })
km.set('v', '<Leader>p', '"+p',    { desc = "Paste from clipboard" })
km.set('v', '<Leader>y', '"+y',    { desc = "Copy to clipboard" })
