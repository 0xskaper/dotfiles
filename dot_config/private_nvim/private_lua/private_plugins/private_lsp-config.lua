return {
	{
		"williamboman/mason.nvim",
		opts = function()
			require("mason").setup({
				ui = {
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		lazy = false,
		opts = {
			auto_install = true,
		},
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = { "saghen/blink.cmp" },
		config = function()
			local capabilities = require("blink-cmp").get_lsp_capabilities()
			-- local lspconfig = require("lspconfig")
			-- local esp_idf_path = os.getenv("IDF_PATH")
			-- vim.lsp.enable("postgres_lsp")
			--
			-- lspconfig.lua_ls.setup({ capabilities = capabilities })
			-- lspconfig.yamlls.setup({ capabilities = capabilities })
			-- if esp_idf_path then
			--   lspconfig.clangd.setup({
			--     capabilities = capabilities,
			--     cmd = {
			--       "/Users/0xskaper/.espressif/tools/esp-clang/esp-19.1.2_20250312/esp-clang/bin/clangd",
			--       "--background-index",
			--       "--query-driver=**",
			--     },
			--     root_dir = function() end,
			--   })
			-- else
			--   lspconfig.clangd.setup({
			--     capabilities = capabilities,
			--     cmd = { "clangd", "--background-index", "--query-driver=**" },
			--   })
			-- end
			-- lspconfig.cmake.setup({ capabilities = capabilities })
			-- lspconfig["sourcekit"].setup({ capabilities = capabilities })
			-- lspconfig.markdown_oxide.setup({ capabilities = capabilities })
			-- lspconfig.gopls.setup({ capabilities = capabilities })
			-- lspconfig.pylsp.setup({ capabilities = capabilities })
			-- lspconfig.html.setup({ capabilities = capabilities })
			-- lspconfig.ast_grep.setup({ capabilities = capabilities })
			-- lspconfig.tinymist.setup({ capabilities = capabilities })
			-- lspconfig.dockerls.setup({ capabilities = capabilities })
			-- lspconfig.bashls.setup({ capabilities = capabilities })
			-- lspconfig.glsl_analyzer.setup({})
			-- lspconfig.ltex.setup({ capabilities = capabilities })
			-- lspconfig.sqlls.setup({ capabilities = capabilities })
			-- lspconfig.postgres_lsp.setup({
			--   cmd = { "/Users/0xskaper/postgrestools" },
			--   filetypes = { "sql" },
			--   root_markers = { "postgrestools.jsonc" },
			-- })
			vim.lsp.enable("clangd")
			vim.lsp.enable("lua_ls")
			vim.lsp.enable("sourcekit")
			vim.lsp.enable("yamlls")

			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
			vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
			vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, {})
		end,
	},
}
