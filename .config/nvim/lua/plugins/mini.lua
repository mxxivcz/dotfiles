return {
	"echasnovski/mini.nvim",
	event = "VeryLazy",
	config = function()
		local snippets = require("mini.snippets")
		snippets.setup({
			snippets = {
				snippets.gen_loader.from_file("~/.config/nvim/snippets/all.json"),
				snippets.gen_loader.from_lang(),
			},
		})
	end,
}
