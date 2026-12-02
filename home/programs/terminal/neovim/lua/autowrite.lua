local m = function()
	if vim.bo.modified and vim.bo.buftype == "" and vim.fn.expand("%") ~= "" then
		require("conform").format({
			async = false,
			lsp_format = "fallback",
		})
		vim.cmd("silent! noautocmd write")
	end
end

return m
