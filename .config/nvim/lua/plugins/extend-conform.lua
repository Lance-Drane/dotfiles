return {
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = {
				c = { "clang_format" },
				cpp = { "clang_format" },
				css = { "prettier" },
				html = { "prettier" },
				javascript = { "prettier" },
				javascriptreact = { "prettier" },
				json = { "prettier" },
				scss = { "prettier" },
				typescript = { "prettier" },
				typescriptreact = { "prettier" },
			},
			formatters = {
				clang_format = {
					-- clang-format ignores .editorconfig, and --fallback-style only takes style names.
					-- So: a project .clang-format wins; otherwise mirror editorconfig's buffer options.
					prepend_args = function(_, ctx)
						if
							vim.fs.find(
								{ ".clang-format", "_clang-format" },
								{ upward = true, path = ctx.dirname }
							)[1]
						then
							return {}
						end
						local bo = vim.bo[ctx.buf]
						local common_style =
							"BasedOnStyle: LLVM, AllowShortIfStatementsOnASingleLine: false,"
						local style = bo.expandtab
								and ("UseTab: Never, IndentWidth: %d"):format(
									vim.fn.shiftwidth()
								)
							or ("UseTab: Always, IndentWidth: %d, TabWidth: %d"):format(
								bo.tabstop,
								bo.tabstop
							)
						return { "--style={" .. common_style .. style .. "}" }
					end,
				},
			},
		},
	},
	{
		"mason-org/mason.nvim",
		opts = { ensure_installed = { "clang-format" } },
	},
}
