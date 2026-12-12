-- lua/plugins/codecompanion.lua
return {
  "olimorris/codecompanion.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    interactions = {
      chat = {
        adapter = "gemini",
        opts = {
          auto_submit_errors = true,
          auto_submit_success = true,
        },
        tools = {
          ["editor"] = {
            callback = "interactions.chat.tools.editor",
          },
        },
      },
      inline = {
        adapter = "gemini",
      },
    },
    adapters = {
      http = {
        gemini = function()
          return require("codecompanion.adapters").extend("gemini", {
            env = {
              api_key = "GEMINI_API_KEY",
            },
            schema = {
              model = {
                default = "gemini-3.8-flash",
              },
            },
          })
        end,
        ollama = function()
          return require("codecompanion.adapters").extend("ollama", {
            schema = {
              model = {
                default = "qwen3-coder:30b",
              },
              num_ctx = {
                default = 8192,
              },
            },
          })
        end,
      },
    },
  },
}
