return {
	'stevearc/oil.nvim',
	---@module 'oil'
	---@type oil.SetupOpts
	opts = {
		-- Oil configuration options go here
		default_file_explorer = true,
		columns = {
			"icon",
			"permissions",
			"size",
			"mtime",
		},
		view_options = {
			show_hidden = true,
		},
		keymaps = {
			["q"] = "actions.close",
		},
		skip_confirm_for_simple_edits = true,
		float = {
			padding = 2,
			max_width = 0.8,
			max_height = 0.8,
			border = "single",
			win_options = {
				winblend = 0,
			},
		},
	},
	dependencies = { { "echasnovski/mini.icons", opts = {} } },
	lazy = false,
}
