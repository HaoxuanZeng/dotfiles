return {
  {
    "folke/snacks.nvim",
    opts = function(_, opts)
      -- Exclude PDF from Snacks image preview
      opts.image = opts.image or {}
      local formats = opts.image.formats or require("snacks").config.image.formats
      opts.image.formats = vim.tbl_filter(function(ext) return ext ~= "pdf" end, formats)
    end,
  },
  {
    "jrf/pdfterm",
    main = "pdfterm",
    lazy = false,
    opts = {
      executable = "pdfterm",
      open_pdf = true,
      compile = false,
      focus_on_inverse = false, -- Keep trailing jump keystrokes out of the source buffer
      focus_on_forward = false,
      log_file = vim.fn.stdpath "state" .. "/pdfterm.log",
    },
    keys = {
      {
        "<LocalLeader>lv",
        "<Cmd>PdfTermForwardSplit<CR>",
        ft = { "tex", "typst" },
        desc = "Preview PDF",
      },
    },
  },
}
