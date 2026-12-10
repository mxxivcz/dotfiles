return {
	{
		"nvim-treesitter/nvim-treesitter",
		opts = {
			ensure_installed = {
				"http",
				"json",
				"groovy",
				"javascript",
			},
		},
		config = function(_, opts)
			vim.filetype.add({
				extension = {
					["http"] = "http",
				},
			})

			require("nvim-treesitter.configs").setup(opts)
		end,
	},
}
