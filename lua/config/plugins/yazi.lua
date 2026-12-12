return {
  "mikavilpas/yazi.nvim",
  event = "VeryLazy",
  dependencies = {
    "folke/snacks.nvim",
  },
  keys = {
    {
      "<leader>-",
      mode = { "n", "v" },
      "<cmd>Yazi<cr>",
      desc = "Open yazi at the current file",
    },
    {
      "<leader>cw",
      "<cmd>Yazi cwd<cr>",
      desc = "Open the file manager in nvim's working directory",
    },
    {
      "<c-up>",
      "<cmd>Yazi toggle<cr>",
      desc = "Resume the last yazi session",
    },
  },
  ---@type YaziConfig
  opts = {
    open_for_directories = false,
    -- Required for reliable event reading and image rendering
    use_ya_for_events_reading = true,
    -- Set winblend to 0 so Kitty graphics protocol images aren't blacked out or semi-transparent
    yazi_floating_window_winblend = 0,
    floating_window_scaling_factor = 0.85,
    keymaps = {
      show_help = "<f1>",
    },
  },
  init = function()
    -- Enable terminal escape sequence passthrough for Kitty graphics in Neovim
    vim.g.yazi_floating_window_winblend = 0
  end,
}
