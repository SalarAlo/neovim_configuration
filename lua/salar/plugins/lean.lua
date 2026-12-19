return {
	"Julian/lean.nvim",
	event = { "BufReadPre *.lean", "BufNewFile *.lean" },
	init = function()
		if vim.fn.executable("lean") == 0 and vim.fn.executable(vim.fn.expand("~/.elan/bin/lean")) == 1 then
			vim.env.PATH = vim.fn.expand("~/.elan/bin") .. ":" .. vim.env.PATH
		end

		vim.g.lean_config = { mappings = true }
	end,
}
