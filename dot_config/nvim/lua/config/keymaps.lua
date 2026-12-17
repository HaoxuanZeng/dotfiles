if vim.g.vscode then return {} end

return {
  {
    "AstroNvim/astrocore",
    opts = {
      mappings = {
        n = {
          ["<Leader>fS"] = { require "snippets.picker", desc = "Snippets" },
          ["<Leader>ge"] = { "<Cmd>Neotree toggle git_status<CR>", desc = "Toggle Git explorer" },
          ["<Leader>e"] = { "<Cmd>Neotree toggle filesystem<CR>", desc = "Toggle explorer" },
        },
      },
    },
  },
  {
    "zbirenbaum/copilot.lua",
    opts = { suggestion = { trigger_on_accept = false, keymap = { accept = "<C-l>" } } },
  },
}
