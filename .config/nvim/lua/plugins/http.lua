return {
	{
		"lima1909/resty.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			vim.keymap.set({ "n", "v" }, "<leader>rr", ":Resty run<Enter>")
		end,
	},
}
