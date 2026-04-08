return {
	{
		"mason-org/mason.nvim",
		lazy = false,
		opts = {
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = { "neovim/nvim-lspconfig" },
		lazy = false,
		--event = { "BufReadPre", "BufNewFile" },
		opts = {
			automatic_enable = true,
			ensure_installed = {
				"lua_ls",
				"ts_ls",
				"vimls",
				"pyright",
				"jsonls",
				"yamlls",
				"cssls",
				"tailwindcss",
				"html",
				"marksman",
			},
		},
	},
}
