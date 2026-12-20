return {
  {
    "sammaji/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    opts = {
      markdown_css = vim.fn.expand "~/.config/nvim/assets/css/markdown.css",
      highlight_css = vim.fn.expand "~/.config/nvim/assets/css/highlight.css",
    },
  },
}
