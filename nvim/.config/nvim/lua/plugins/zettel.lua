local root = vim.uv.fs_realpath(vim.fn.expand("~/Source/local/zettel.nvim"))

return {
	{
		dir = root,
		name = "zettel.nvim",
		lazy = false,
		init = function()
			vim.api.nvim_create_autocmd("BufWritePost", {
				group = vim.api.nvim_create_augroup("ZettelDevReload", { clear = true }),
				pattern = "*.lua",
				callback = function(args)
					local file = vim.uv.fs_realpath(args.file)
					if not (file and vim.startswith(file, root .. "/")) then
						return
					end
					for name in pairs(package.loaded) do
						if name:match("^zettel") then
							package.loaded[name] = nil
						end
					end
					dofile(root .. "/plugin/zettel.lua")
					vim.system({ "notify-send", "-t", "2000", "zettel plugin reloaded" })
				end,
			})
		end,
	},
}
