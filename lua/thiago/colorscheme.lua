local state_file = vim.fn.stdpath("state") .. "/colorscheme"

local M = {}

function M.save(name)
	vim.fn.writefile({ name }, state_file)
end

function M.load()
	local ok, lines = pcall(vim.fn.readfile, state_file)
	if ok and lines[1] then
		return lines[1]
	end
	return "gruvbox"
end

return M
