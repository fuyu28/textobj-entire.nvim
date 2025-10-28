local M = {}

local function get_content_range(bufnr)
    local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
    local first, last
    for i, line in ipairs(lines) do
        if line:match("%S") then
            first = i
            break
        end
    end
    for i = #lines, 1, -1 do
        if lines[i]:match("%S") then
            last = i
            break
        end
    end
    if not first then
        first = 1
    end
    if not last then
        last = #lines
    end
    return first, last
end

local function select_entire_buffer()
    local last_line = vim.api.nvim_buf_line_count(0)
    vim.api
        .nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>ggV" .. last_line .. "G", true, false, true), "nx", false)
end

local function select_inner_buffer()
    local first, last = get_content_range(0)
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(string.format("<Esc>:%d<CR>V%dG", first, last), true, false,
        true), "nx", false)
end

local function map_textobj(lhs, fn)
    vim.keymap.set({"x", "o"}, lhs, fn, {
        silent = true,
        noremap = true,
        desc = "textobj " .. lhs
    })
end

function M.setup()
    map_textobj("ae", select_entire_buffer)
    map_textobj("ie", select_inner_buffer)
end

return M
