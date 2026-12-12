return {
  "nvim-java/nvim-java",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "neovim/nvim-lspconfig",
    "nvim-telescope/telescope.nvim",
  },
  config = function()
    require("java").setup()
  end,
}
