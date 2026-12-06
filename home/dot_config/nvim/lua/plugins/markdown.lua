-- Markdown をバッファ内でリアルタイムに描画する。
-- 見出し・コードブロック・表・チェックボックスなどを装飾表示し、
-- カーソル行は生のテキストに戻るので編集はそのまま行える。
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
    ft = { "markdown" },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
      file_types = { "markdown" },
      code = { sign = false, width = "block", right_pad = 1 },
      heading = { sign = false },
    },
    keys = {
      { "<leader>um", "<cmd>RenderMarkdown toggle<cr>", ft = "markdown", desc = "Toggle Render Markdown" },
    },
  },

  -- 画像も含めてブラウザでリアルタイムプレビューする。
  -- Windows の WezTerm では端末内に画像を表示できないため、こちらを使う。
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    -- 配布バイナリのダウンロードは Windows で失敗しやすいので、Node.js で動かす。
    build = "cd app && npm install",
    keys = {
      { "<leader>cp", "<cmd>MarkdownPreviewToggle<cr>", ft = "markdown", desc = "Markdown Preview" },
    },
  },
}
