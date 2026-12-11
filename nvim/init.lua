vim.g.mapleader      = " "
vim.g.maplocalleader = "\\"

vim.treesitter.start = function() end -- я рот ебал этого долбоеба блять

require("config.lazy")
require("config.options")
require("config.keybinds")
require("config.lsp")
require("config.neovide")
