return {
	{
		"rebelot/kanagawa.nvim",
		priority = 1000,
		config = function()
			local kanagawa = require("kanagawa")

			kanagawa.setup({
				commentStyle = { italic = false },
				keywordStyle = { italic = false },
				functionStyle = { italic = false },
				typeStyle = { italic = false },
				transparent = true,

				overrides = function(colors)
					local theme = colors.theme
					return {
						Pmenu = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 },
						PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
						PmenuSbar = { bg = theme.ui.bg_m1 },
						PmenuThumb = { bg = theme.ui.bg_p2 },
					}
				end,
			})
		end,
		-- init = function()
		--     vim.cmd.colorscheme("kanagawa-dragon")
		-- end,
	},

	{
		"ellisonleao/gruvbox.nvim",
		priority = 1000,
		config = true,
		opts = {
			italic = {
				strings = false,
				emphasis = false,
				comments = false,
				folds = false,
			},
			inverse = false,
			contrast = "hard",
			transparent_mode = true,
		},
		init = function()
			local theme = require("thiago.colorscheme")
			if not pcall(vim.cmd.colorscheme, theme.load()) then
				vim.notify("saved colorscheme is gone, using gruvbox", vim.log.levels.WARN)
				vim.cmd.colorscheme("gruvbox")
			end
		end,
	},

	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			style = "night",
			transparent = true,
			styles = {
				comments = { italic = false },
				keywords = { italic = false },
				-- sidebars = "transparent",
				-- floats = "transparent",
			},
		},
		-- init = function()
		-- 	vim.cmd.colorscheme("tokyonight")
		-- end,
	},

	{
		"rose-pine/neovim",
		name = "rose-pine",
		priority = 1000,
		opts = {
			variant = "main",
			styles = {
				italic = false,
			},
		},
		-- init = function()
		-- 	vim.cmd.colorscheme("rose-pine")
		-- end,
	},

	{
		"ember-theme/nvim",
		name = "ember",
		priority = 1000,
		opts = {
			transparent = true,
			-- ember ignores its `styles` option, so italics are stripped here
			on_highlights = function(highlights)
				for _, hl in pairs(highlights) do
					hl.italic = nil
				end
			end,
		},
	},
}
