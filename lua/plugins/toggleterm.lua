return {
  "akinsho/toggleterm.nvim",
  version = "*",
  opts = {
    open_mapping = [[<c-\>]],
    direction = "float",
    auto_scroll = false,
  },
  config = function(_, opts)
    require("toggleterm").setup(opts)
    local Terminal = require("toggleterm.terminal").Terminal

    local opencode = Terminal:new({
      cmd = "OPENCODE_EXPERIMENTAL_PLAN_MODE=true opencode",
      dir = vim.fn.getcwd(),
      direction = "float",
      hidden = true,
      count = 9,
      on_open = function(term)
        vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<C-\\>", "<cmd>close<CR>", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(term.bufnr, "n", "<C-\\>", "<cmd>close<CR>", { noremap = true, silent = true })
      end,
    })

    function _G.toggle_opencode()
      opencode:toggle()
    end

    vim.keymap.set("n", "<leader>aa", "<cmd>lua _G.toggle_opencode()<CR>", { desc = "Toggle opencode terminal" })

    local claude = Terminal:new({
      cmd = "claude",
      dir = vim.fn.getcwd(),
      direction = "float",
      hidden = true,
      count = 10,
      on_open = function(term)
        vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<C-\\>", "<cmd>close<CR>", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(term.bufnr, "n", "<C-\\>", "<cmd>close<CR>", { noremap = true, silent = true })
      end,
    })

    function _G.toggle_claude()
      claude:toggle()
    end

    vim.keymap.set("n", "<leader>ai", "<cmd>lua _G.toggle_claude()<CR>", { desc = "Toggle claude terminal" })

    local antigravity = Terminal:new({
      cmd = "agy --dangerously-skip-permissions",
      dir = vim.fn.getcwd(),
      direction = "float",
      hidden = true,
      count = 9,
      on_open = function(term)
        vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<C-\\>", "<cmd>close<CR>", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(term.bufnr, "n", "<C-\\>", "<cmd>close<CR>", { noremap = true, silent = true })
      end,
    })

    function _G.toggle_antigravity()
      antigravity:toggle()
    end

    vim.keymap.set("n", "<leader>ag", "<cmd>lua _G.toggle_antigravity()<CR>", { desc = "Toggle antigravity terminal" })

    local codex = Terminal:new({
      cmd = "codex --dangerously-bypass-approvals-and-sandbox",
      dir = vim.fn.getcwd(),
      direction = "float",
      hidden = true,
      count = 9,
      on_open = function(term)
        vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<C-\\>", "<cmd>close<CR>", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(term.bufnr, "n", "<C-\\>", "<cmd>close<CR>", { noremap = true, silent = true })
      end,
    })

    function _G.toggle_codex()
      codex:toggle()
    end

    vim.keymap.set("n", "<leader>ac", "<cmd>lua _G.toggle_codex()<CR>", { desc = "Toggle codex terminal" })
  end,
}
