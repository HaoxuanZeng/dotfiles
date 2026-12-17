return function()
  if vim.bo.buftype ~= "" or not vim.bo.modifiable then
    vim.notify("Open an editable file to search snippets", vim.log.levels.INFO)
    return
  end
  local ls = require "luasnip"
  local buf, win = vim.api.nvim_get_current_buf(), vim.api.nvim_get_current_win()
  local cursor = vim.api.nvim_win_get_cursor(win)
  local changedtick = vim.api.nvim_buf_get_changedtick(buf)
  local filetype = vim.bo.filetype
  local available = ls.available(function(snippet) return snippet end)
  local items, seen = {}, {}
  for _, ft in ipairs(ls.get_snippet_filetypes()) do
    for _, snippet in ipairs(available[ft] or {}) do
      if not seen[snippet] then
        seen[snippet] = true
        local description = snippet.description or snippet.name or ""
        if type(description) == "table" then description = table.concat(description, " ") end
        items[#items + 1] = {
          text = ("%s  %s  [%s]"):format(snippet.trigger, description, ft):gsub("\n", " "),
          snippet = snippet,
        }
      end
    end
  end
  if #items == 0 then
    vim.notify("No snippets available for " .. filetype, vim.log.levels.INFO)
    return
  end
  table.sort(items, function(a, b) return a.text < b.text end)
  return require("snacks").picker {
    title = "Snippets: " .. filetype,
    items = items,
    format = "text",
    matcher = { sort_empty = false },
    layout = { preset = "default" },
    preview = function(ctx)
      local ok, lines = pcall(ctx.item.snippet.get_docstring, ctx.item.snippet)
      ctx.preview:reset()
      ctx.preview:set_lines(ok and lines or { "Snippet preview unavailable" })
      ctx.preview:highlight { ft = filetype }
    end,
    confirm = function(picker, item)
      picker:close()
      if not item then return end
      vim.schedule(function()
        if not vim.api.nvim_win_is_valid(win) or vim.api.nvim_win_get_buf(win) ~= buf then return end
        if vim.api.nvim_buf_get_changedtick(buf) ~= changedtick then
          vim.notify("File changed; reopen the snippet picker before inserting", vim.log.levels.WARN)
          return
        end
        vim.api.nvim_set_current_win(win)
        vim.api.nvim_win_set_cursor(win, cursor)
        ls.snip_expand(item.snippet, { pos = { cursor[1] - 1, cursor[2] } })
      end)
    end,
  }
end
