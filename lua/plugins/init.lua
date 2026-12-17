return {
  {
    "olimorris/codecompanion.nvim",
    version = "^19.0.0",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    cmd = { "CodeCompanion", "CodeCompanionActions", "CodeCompanionChat", "CodeCompanionCodeReview" },
    keys = {
      { "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", mode = { "n", "v" }, desc = "Toggle CodeCompanion chat" },
      { "<leader>ca", "<cmd>CodeCompanionActions<cr>", mode = { "n", "v" }, desc = "CodeCompanion actions" },
      { "<leader>cs", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "Add selection to CodeCompanion chat" },
    },
    opts = {
      adapters = {
        acp = {
          codex = function()
            return require("codecompanion.adapters").extend("codex", {
              env = {
                CODEX_PATH = "/usr/local/bin/codex",
              },
            })
          end,
        },
      },
      interactions = {
        chat = {
          adapter = "kimi_cli",
        },
      },
      display = {
        chat = {
          window = {
            width = 50,
            opts = {
              winfixwidth = true,
            },
          },
        },
      },
    },
  },

  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      view = {
        preserve_window_proportions = true,
      },
    },
  },

  {
    "stevearc/conform.nvim",
    event = 'BufWritePre',
    opts = {
      format_on_save = function(bufnr)
        if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
          return
        end
        return { timeout_ms = 500, lsp_fallback = true }
      end,
    },
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "mrcjkb/rustaceanvim",
    ft = { "rust" },
    config = function()
      -- Preuzmi standardne NvChad on_attach funkcije (za gd, gi, itd.)
      local on_attach = require("nvchad.configs.lspconfig").on_attach

      vim.g.rustaceanvim = {
        server = {
          on_attach = function(client, bufnr)
            -- Aktiviraj standardne NvChad prečice
            on_attach(client, bufnr)

            -- Dodaj Rust specifične prečice
            local map = vim.keymap.set
            map("n", "<leader>ra", "<cmd>RustLsp codeAction<cr>", { buffer = bufnr, desc = "Rust Code Action" })
            map("n", "<leader>rr", "<cmd>RustLsp runnables<cr>", { buffer = bufnr, desc = "Rust Run" })
            map("n", "<leader>rd", "<cmd>RustLsp debuggables<cr>", { buffer = bufnr, desc = "Rust Debug" })
            map("n", "<leader>rm", "<cmd>RustLsp expandMacro<cr>", { buffer = bufnr, desc = "Rust Expand Macro" })

          end,
        },
      }
    end,
  },
}
