if vim.g.vscode then return {} end

return {
  {
    "AstroNvim/astrocore",
    opts = function(_, opts)
      local n = opts.mappings.n
      n["<Leader>P"], n["<Leader>fC"] = n["<Leader>fC"], nil

      n["<Leader>r"] = {
        function()
          require("snacks").terminal.toggle(nil, {
            count = 2,
            win = {
              position = "right",
              width = 0.5,
              wo = {
                winhighlight = "",
              },
            },
          })
        end,
        desc = "Toggle right Snacks terminal",
      }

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
