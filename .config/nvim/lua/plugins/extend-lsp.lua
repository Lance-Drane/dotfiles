return {
	{
		"neovim/nvim-lspconfig",
		opts = function(_, opts)
			opts.servers.ruff = {
				init_options = {
					settings = {
						configurationPreference = "filesystemFirst",
						lineLength = 100,
					},
				},
			}

			opts.servers.basedpyright = {
				settings = {
					basedpyright = {
						analysis = {
							typeCheckingMode = "basic",
							ignore = { "*" },
						},
						disableOrganizeImports = true,
					},
				},
			}

			-- use rust_analyzer on system, not mason
			-- opts.server.rust_analyzer = {
			-- 	mason = false,
			-- }
		end,
	},
	{
		-- this creates a new 'htmljinja' syntax for .html.[jinja|j2|jinja2] files
		"geigerzaehler/tree-sitter-jinja2",
		config = true,
	},
}
