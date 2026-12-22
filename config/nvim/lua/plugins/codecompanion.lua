return {
  "olimorris/codecompanion.nvim",

  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "hrsh7th/nvim-cmp", -- Optional: for autocompletion
    "nvim-telescope/telescope.nvim", -- Optional: for telescope
  },

  opts = {
    -- adapters now live under `adapters.http`; top-level
    -- entries are ignored. The built-in ollama adapter already points at
    -- http://localhost:11434.
    adapters = {
      http = {
        ollama = function()
          return require("codecompanion.adapters").extend("ollama", {
            schema = {
              model = {
                default = "qwen2.5-coder:1.5b", -- default model
              },
            },
          })
        end,
      },
    },
    display = {
      action_palette = {
        width = 95,
        height = 10,
        prompt = "Prompt ",
        provider = "default",
        opts = {
          show_preset_actions = true,
          show_preset_prompts = true,
          title = "CodeCompanion Actions",
        },
      },
    },
    -- `strategies` was renamed to `interactions` (codecompanion v18)
    interactions = {
      cmd = { adapter = "ollama" },
      chat = { adapter = "ollama" },
      inline = { adapter = "ollama" },
    },
    mcp = {
      servers = {
        ["docker-mcp"] = {
          cmd = { "docker", "run", "-i", "--rm", "mcp/mcp-python-refactoring" },
        },
      },
    },
  },
  -- keys = {
  --   { "<leader>a", nil, desc = "ai" },
  --   { "<leader>ax", "<cmd>CodeCompanionActions<cr>", desc = "CC Actions", mode = { "n", "v" } },
  --   { "<leader>ay", "<cmd>CodeCompanion<cr>", desc = "CC Inline", mode = { "n", "v" } },
  --   { "<leader>az", "<cmd>CodeCompanionChat Toggle<cr>", desc = "CC Chat", mode = { "n", "v" } },
  -- },
}
