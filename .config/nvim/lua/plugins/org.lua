return {
	{
		"xheisenbugx/org.nvim",
		main = "org",
		lazy = false,
		config = function()
			local directory = (os.getenv("ROAMDB") == "work") and "~/Work/Org" or "~/Nextcloud/Org"

			local opts = {
				org_directory = directory,
				agenda_files = { directory .. "/**/*.org" },
				default_notes_file = directory .. "/Inbox.org",

				agenda = {
					span = "day",
				},

				adapt_indentation = true,
				startup_folded = "overview",

				capture = {},

				ui = {
					indent_mode = true,
					bullets = { "󱓻", "󰇽", "▶", "◍" },
					todo_keyword_faces = {
						BLOCKED = ":foreground #dc322f :foreground #fdf6e3",
						DONE = ":background #859900 :foreground #fdf6e3",
						TODO = ":background #268bd2 :foreground #fdf6e3",
					},
				},

				extensions = {
					cli = {
						install_dir = "~/.local/bin",
					},
					roam = {
						directory = directory,
						dailies = {
							directory = "Daily/",
						},
						capture_templates = {
							d = {
								description = "default",
								type = "plain",
								template = "%?",
								target = "${slug}.org",
								head = "#+title: ${title}\n",
								unnarrowed = true,
							},
						},
					},
				},

				mappings = {
					org = {
						meta_left = ":tabprevious<cr>",
						meta_right = ":tabnext<cr>",
					},
				},
			}

			require("org").setup(opts)

			vim.keymap.set("n", "<leader>nf", ":Org roam_node_find<enter>")
			vim.keymap.set("n", "<leader>nn", ":Org roam_dailies_goto_today<enter>")

			vim.cmd([[
        highlight OrgHeadlineLevel1 guifg=#dc322f
        highlight OrgHeadlineLevel2 guifg=#2aa198
        highlight OrgHeadlineLevel3 guifg=#268bd2
        highlight OrgHeadlineLevel4 guifg=#859900
      ]])
		end,
	},
}

-- return {
-- 	{
-- 		"kristijanhusak/org-lsp",
-- 		build = ":OrgLspDownload",
-- 		init = function()
-- 			vim.g.org_lsp = {
-- 				settings = {
-- 					org_agenda_files = { "~/Nextcloud/Org" },
-- 					org_roam_enabled = true,
-- 					org_roam_directory = "~/Nextcloud/Org",
-- 					org_bullets_mode = true,
-- 					virtual_indent = true,
-- 				},
-- 			}
-- 		end,
-- 	},
-- }
