require'nvim-treesitter'.setup {
	ensure_installed = { "lua", "vim", "javascript", "typescript", "rust", "bash", "python", "vimdoc", "css", "html", "scss" },
	sync_install = false,
	auto_install = true,
	highlight = {
		-- `false` will disable the whole extension
		enable = true,
		additional_vim_regex_highlighting = false,
	},
}


-- local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
-- Force nvim-treesitter to show you what's actually happening
require('nvim-treesitter.install').prefer_git = true
