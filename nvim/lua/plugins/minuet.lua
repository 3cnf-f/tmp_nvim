return {
  "milanglacier/minuet-ai.nvim",
  dependencies = {
    -- nvim-cmp source (minuet registers itself via cmp.register_source)
    "hrsh7th/nvim-cmp",
  },
  config = function()
    local minuet = require("minuet")

    minuet.setup({
      provider = "codestral",
      request_timeout = 4,
      throttle = 1500,
      debounce = 600,
      context_window = 8000,
      n_completions = 3,

      -- Auto-trigger stays off by default in both frontends; use toggles.
      cmp = { enable_auto_complete = false },

      -- Virtual text frontend: binds its own insert-mode keymaps from this
      -- table (see minuet.virtualtext.set_keymaps). Mirrors the old neocodeium
      -- bindings (<A-l> accept, <A-o>/<A-p> word/line, <A-h> dismiss, <A-j>/<A-k> cycle).
      virtualtext = {
        auto_trigger_ft = {},
        show_on_completion_menu = false,
        keymap = {
          accept = "<A-l>",
          accept_line = "<A-p>",
          accept_word = "<A-o>",
          accept_n_lines = nil,
          next = "<A-j>",
          prev = "<A-k>",
          dismiss = "<A-h>",
        },
      },

      provider_options = {
        codestral = {
          api_key = "MISTRAL_API_KEY",
          end_point = "https://codestral.mistral.ai/v1/fim/completions",
          model = "codestral-latest",
          stream = true,
          optional = {
            max_tokens = 256,
            stop = { "\n\n" },
          },
        },
      },
    })

    local km = vim.keymap

    -- --- Toggles (one for each frontend) ---
    km.set("n", "<leader>mc", function()
      vim.cmd("Minuet cmp toggle")
    end, { desc = "Minuet: toggle cmp auto-complete" })

    km.set("n", "<leader>mv", function()
      vim.cmd("Minuet virtualtext toggle")
    end, { desc = "Minuet: toggle virtual text" })
  end,
}