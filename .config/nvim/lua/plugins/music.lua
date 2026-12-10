return {
	"gruvw/strudel.nvim",
	build = "npm install",
	config = function()
		local strudel = require("strudel")
		strudel.setup({
			ui = {
				hide_menu_panel = true,
				hide_top_bar = true,
			},
			browser_exec_path = "/usr/bin/ungoogled-chromium",
		})

		vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
			pattern = { "*.str" },
			callback = function()
				vim.keymap.set("n", "<leader>l", strudel.launch)
				vim.keymap.set("n", "<leader>f", strudel.toggle)
				vim.keymap.set("n", "<leader>s", function()
					vim.cmd("write!")
					strudel.update()
				end)
			end,
		})
	end,
}
