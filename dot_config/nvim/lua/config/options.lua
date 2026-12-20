if vim.env.SSH_CONNECTION then vim.g.clipboard = "osc52" end

---@type LazySpec
return {
  {
    "AstroNvim/astrocore",
    opts = {
      features = {
        large_buf = { size = 1024 * 256, lines = 10000 },
        autopairs = true,
        cmp = true,
        diagnostics = true,
        highlighturl = true,
        notifications = true,
      },
      diagnostics = {
        virtual_text = true,
        virtual_lines = false,
        update_in_insert = false,
        underline = true,
        severity_sort = true,
      },
      options = {
        opt = {
          relativenumber = false,
          number = true,
          spell = false,
          signcolumn = "yes",
          wrap = true,
          autochdir = false,
        },
      },
    },
  },
  {
    "AstroNvim/astroui",
    opts = {
      colorscheme = "houston",
    },
  },
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        list = {
          selection = {
            preselect = true,
            auto_insert = false,
          },
        },
        menu = {
          border = "rounded",
          max_height = 15,
          scrollbar = false,

          draw = {
            gap = 1,
            padding = 1,
            treesitter = { "lsp" },

            columns = {
              { "kind_icon" },
              { "label" },
              { "kind" },
              { "label_description" },
            },

            components = {
              label = {
                width = { max = 26 },
              },
              label_description = {
                width = { max = 20 },
              },
            },
          },
        },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 0,
          update_delay_ms = 80,
          treesitter_highlighting = true,

          window = {
            border = "rounded",
            scrollbar = true,

            max_width = 68,
            max_height = 28,
            desired_min_width = 36,
            desired_min_height = 10,

            direction_priority = {
              menu_north = { "e", "w", "n", "s" },
              menu_south = { "e", "w", "s", "n" },
            },
          },
        },
        ghost_text = {
          enabled = false,
        },
      },
      signature = {
        enabled = true,
        window = {
          border = "rounded",
          max_width = 75,
          max_height = 8,
        },
      },
    },
  },
  {
    "folke/which-key.nvim",
    opts = {
      preset = "helix",
    },
  },
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      source_selector = {
        sources = {
          { source = "filesystem" },
          { source = "git_status" },
        },
      },
      filesystem = {
        bind_to_cwd = true,
        follow_current_file = { enabled = false },
      },
    },
  },
  {
    "devbydaniel/houston.nvim",
    opts = {
      transparent = false,
      italic_comments = true,
    },
  },
  {
    "folke/noice.nvim",
    opts = {
      cmdline = {
        enabled = true,
        view = "cmdline_popup",
      },
      lsp = {
        hover = { enabled = false },
        signature = { enabled = false },
      },
      presets = {
        bottom_search = false,
        command_palette = true,
        long_message_to_split = true,
      },
    },
  },
  {
    "rebelot/heirline.nvim",
    opts = function(_, opts)
      table.insert(opts.statusline, 7, {
        condition = function() return vim.g.remote_neovim_host == true end,
        provider = function() return (" REMOTE: %s "):format(vim.uv.os_gethostname()) end,
        hl = { bold = true },
      })

      local sl = opts.statusline
      local status = require "astroui.status"
      local p = status.provider

      -- Diagnostics
      sl[10] = status.component.diagnostics { surround = false }

      -- Cursor position, encoding and filetype
      sl[11] = {
        condition = function() return vim.bo.buftype == "" end,
        { provider = "  Ln %l, Col %v  " },
        { provider = p.file_encoding(), hl = { fg = "git_branch_fg" } },
        { provider = p.filetype { separator = { left = "  {} ", right = " " } } },
      }

      -- LSP
      sl[12] = status.component.builder {
        {
          provider = p.lsp_client_names {
            separator = { left = " 󰄭 ", right = " " },
            integrations = { null_ls = false },
          },
        },
        surround = { separator = { "", "" }, color = { main = "file_info_bg", right = "blank_bg" } },
      }

      -- Working directory
      sl[13] = status.component.builder {
        { provider = "  %{fnamemodify(getcwd(), ':t')} " },
        hl = { fg = "mode_fg", bold = true },
        surround = {
          separator = { "", "" },
          color = function() return { main = status.hl.mode_bg(), left = "blank_bg" } end,
        },
      }
    end,
  },
}
