if vim.g.vscode then return {} end

return {
  {
    "AstroNvim/astrocore",
    opts = function(_, opts)
      local n = opts.mappings.n
      n["<Leader>P"], n["<Leader>fC"] = n["<Leader>fC"], nil

      local function terminal(key, position, count)
        local function hide(term)
          local before = vim.api.nvim_get_current_line():sub(1, vim.api.nvim_win_get_cursor(0)[2])
          if before:match "%S$" or vim.fn.getchar(1) ~= 0 then return key end
          vim.schedule(function() term:hide() end)
        end

        n[key] = {
          function()
            require("snacks").terminal.toggle(nil, {
              count = count,
              win = { position = position, keys = { hide = { key, hide, mode = "t", expr = true } } },
            })
          end,
          desc = "Toggle " .. position .. " Snacks terminal",
        }
      end

      terminal("<Leader>j", "bottom", 1)
      terminal("<Leader>r", "right", 2)

      n["<Leader>fS"] = { require "snippets.picker", desc = "Snippets" }
      n["<Leader>ge"] = { "<Cmd>Neotree toggle git_status<CR>", desc = "Toggle Git explorer" }
      n["<Leader>e"] = { "<Cmd>Neotree toggle filesystem<CR>", desc = "Toggle explorer" }
    end,
  },
  {
    "zbirenbaum/copilot.lua",
    opts = { suggestion = { trigger_on_accept = false, keymap = { accept = "<C-l>" } } },
  },
}
