local npairs = require("nvim-autopairs")
local Rule = require("nvim-autopairs.rule")

local is_not_comment = function()
	return function(info)
		local pos = vim.api.nvim_win_get_cursor(0)
		local node = vim.treesitter.get_node({
			pos = {
				pos[1] - 1,
				pos[2] - 1,
			},
		})

		if node and node:type() == "comment" then
			return false
		end

		return info.line:sub(info.col):match("^%s*$") ~= nil
	end
end

npairs.add_rule(Rule("= ", ";", "nix"):with_pair(is_not_comment()):set_end_pair_length(1))
