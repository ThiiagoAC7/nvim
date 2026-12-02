return {

	{
		"lervag/vimtex",
		tag = "v2.17", -- VimTeX requires Vim version 9.2 or Neovim version 0.12.4. older versions remain at the v2.17 tag
		init = function()
			vim.g.vimtex_view_method = "zathura"
			-- vim.g.vimtex_quickfix_mode = 0 -- dont open quickfix window automatically
			vim.g.vimtex_quickfix_autoclose_after_keystrokes = 1
			vim.g.vimtex_quickfix_mode = 0
		end,
	},

	-- { "ziglang/zig.vim" },

	{
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		ft = { "markdown" },
		build = function()
			vim.fn["mkdp#util#install"]()
		end,
	},

	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
		opts = {
			heading = {
				backgrounds = {},
				sign = false,
				icons = { "󰎦 ", "󰎩 ", "󰎬 ", "󰎮 ", "󰎰 ", "󰎵 ", "󰎸 " },
			},
			code = { sign = false },
		},
	},

	{
		"XXiaoA/atone.nvim",
		cmd = "Atone",
		opts = {
			layout = {
				direction = "right",
			},
			ui = {
				-- refer to `:h 'winborder'`
				border = "rounded",
				-- compact graph style
				compact = true,
			},
		},
		keys = {
			vim.keymap.set("n", "<leader>u", "<cmd>Atone toggle<CR>", { desc = "[U]ndo [T]ree" }),
		},
	},
}
