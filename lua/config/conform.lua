local conform = require("conform")

conform.setup({
	formatters_by_ft = {
		lua = { "lua-format" },
		python = { "black" },
		javascript = { "prettierd", "prettier", stop_after_first = true },
		typescript = { "prettierd", "prettier", stop_after_first = true },

		c = { "clang-format" },
		cpp = { "clang-format" },
	},
	format_on_save = { lsp_fallback = true, async = false, timeout_ms = 1000 },
})
