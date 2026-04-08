return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	---@module 'render-markdown'
	---@type render.Config
	opts = {
		enabled = true,
		render_modes = { "n", "c", "t" },
		anti_conceal = {
			enabled = true,
		},
		heading = {
			-- Uses Nerd Font icons for headers (H1, H2, etc.)
			icons = { "H1 ", "H2 ", "H3 ", "H4 ", "H5 ", "H6 " },
		},
	},
}
