return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require("lspconfig")

      lspconfig.csharp_ls.setup({
        cmd = { "csharp-ls" },
        root_dir = lspconfig.util.root_pattern("*.sln", "*.csproj", ".git"),
      })

      -- démarre automatiquement sur les fichiers C#
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "cs",
        callback = function()
          vim.cmd("LspStart csharp_ls")
        end,
      })
    end,
  },
}
