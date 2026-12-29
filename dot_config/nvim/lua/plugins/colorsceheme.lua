return {
	"projekt0n/github-nvim-theme",
	name = "github-theme",
	lazy = false,
	priority = 1000,
	config = function()
		require("github-theme").setup({
			options = {
				transparent = true,
			},
			groups = {
				all = {
					-- transparent = true also clears float backgrounds, which makes them blend into the editor
					NormalFloat = { bg = "palette.canvas.overlay" },
					-- the default border color equals canvas.overlay, so it would vanish against the new bg
					FloatBorder = { fg = "fg3", bg = "palette.canvas.overlay" },
					FloatTitle = { bg = "palette.canvas.overlay" },
				},
			},
		})

		vim.cmd("colorscheme github_dark_default")
	end,
}
