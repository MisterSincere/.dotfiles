vim.keymap.set("i", "<CR>", function()
    local col = vim.fn.col(".")
    local line = vim.api.nvim_get_current_line()

    if line:sub(col - 1, col) == "()" then
	return vim.api.nvim_replace_termcodes(
	    "<CR><C-o>==<C-o>O", true, false, true
	)
    end

    return MiniPairs.cr()
end, {
    buffer = true,
    expr = true,
    replace_keycodes = false,
})
