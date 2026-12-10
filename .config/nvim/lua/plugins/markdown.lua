return {
	{
		"timantipov/md-table-tidy.nvim",
		opts = {
			padding = 1,
			keymap = {
				table_tidy = "<leader>mt",
				table_tidy_all = "<leader>ma",
			},
		},
	},
	{
		"brianhuster/live-preview.nvim",
		dependencies = {
			"ibhagwan/fzf-lua",
		},
	},
}
