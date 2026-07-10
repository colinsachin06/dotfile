return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },

    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      -- ======================
      -- UI SETUP
      -- ======================
      dapui.setup()

      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end

      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end

      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end

      -- ======================
      -- SIGNS (visual markers)
      -- ======================
      vim.fn.sign_define("DapBreakpoint", {
        text = "●",
        texthl = "Error",
      })

      vim.fn.sign_define("DapStopped", {
        text = "▶",
        texthl = "String",
        linehl = "Visual",
      })

      -- ======================
      -- 🔥 GDB DAP ADAPTER
      -- ======================
      dap.adapters.gdb = {
        type = "executable",
        command = "gdb",
        args = { "--interpreter=dap" },
      }

      -- ======================
      -- 🔥 C / C++ CONFIG
      -- ======================
      dap.configurations.cpp = {
        {
          name = "Launch C++",
          type = "gdb",
          request = "launch",
          program = function()
            return vim.fn.getcwd() .. "/app"
          end,
          cwd = "${workspaceFolder}",
          stopAtBeginningOfMainSubprogram = false,
        },
      }

      dap.configurations.c = dap.configurations.cpp

      -- ======================
      -- 🔥 KEYBINDINGS
      -- ======================
      local opts = { noremap = true, silent = true }

      vim.keymap.set("n", "<F5>", function() dap.continue() end, opts)
      vim.keymap.set("n", "<F10>", function() dap.step_over() end, opts)
      vim.keymap.set("n", "<F11>", function() dap.step_into() end, opts)
      vim.keymap.set("n", "<F12>", function() dap.step_out() end, opts)

      vim.keymap.set("n", "<leader>b", function() dap.toggle_breakpoint() end, opts)
      vim.keymap.set("n", "<leader>du", function() dapui.toggle() end, opts)
    end,
  },
}
