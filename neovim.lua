-- Omarchy's live theme switch skips setup(), so vscode.nvim would keep the old style.
vim.api.nvim_create_autocmd("ColorSchemePre", {
	group = vim.api.nvim_create_augroup("omarchy-vscode-style", { clear = true }),
	pattern = "vscode",
	callback = function()
		require("vscode").setup({ style = "light" })
	end,
})

return {
	{
		"Mofiqul/vscode.nvim",
		priority = 1000,
		opts = { style = "light" },
	},
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "vscode",
		},
	},
}
