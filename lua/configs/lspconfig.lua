vim.lsp.enable({ "html", "cssls", "bashls", "clangd", "dockerls", "docker_compose_language_service", "gopls", "jdtls", "lua_ls", "pyright", "svelte", "rust_analyzer", "texlab", "nil_ls", "terraformls", "tinymist" })

-- Write here all the the name of lsp you want to enable. To get their name, please refer to https://github.com/neovim/nvim-lspconfig--

-- If you want to search directly in neovim :help lspconfig-all. 
-- You can after that search your language. Exemple search for rust lsp write /rust and find your config

vim.diagnostic.config({
  virtual_text = true,
  virtual_lines = false}) -- display lsp diagnostic in line for the user. Change current_line to true to display only the diagnostic when cursor is on the specific line. Only work natively with neovim >= 0.11



-- read :h vim.lsp.config for changing options of lsp servers 
--
-- Hightlighing sames variables. May break after change, so check news on neovim

if vim.lsp.inlay_hint then
  vim.lsp.inlay_hint.enable(true)
end

