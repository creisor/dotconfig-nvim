-- Renders markdown in the buffer (headings, code blocks, tables, checkboxes).
-- The required markdown / markdown_inline parsers ship with Neovim. nvim-treesitter
-- (configured in gopher.lua) adds the optional html (comments, inline HTML) and
-- yaml (front matter) parsers. The opts function appends to ensure_installed
-- rather than replacing gopher's list. LaTeX is off: no parser or converter is
-- installed. Toggle with :RenderMarkdown toggle.
return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" },
  dependencies = {
    "nvim-tree/nvim-web-devicons",
    {
      "nvim-treesitter/nvim-treesitter",
      opts = function(_, opts)
        opts.ensure_installed = vim.list_extend(opts.ensure_installed or {}, { "html", "yaml" })
      end,
    },
  },
  opts = {
    latex = { enabled = false },
  },
}
