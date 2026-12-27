-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local map = LazyVim.safe_keymap_set

-- Move to window using the <ctrl> hjkl keys.
-- In tmux, vim-tmux-navigator handles it. In Rex, move between vim splits and,
-- at vim's edge, hand off to Rex (`rex focus`) to move to the neighbouring pane.
-- Rex's side of this lives in ~/.config/rex/init.lua.
local function navigate(wincmd, tmux_cmd, rex_direction)
  return function()
    if vim.env.TMUX then
      vim.cmd(tmux_cmd)
      return
    end
    local win = vim.api.nvim_get_current_win()
    vim.cmd("wincmd " .. wincmd)
    if vim.api.nvim_get_current_win() == win and vim.env.REX_BLOCK and vim.fn.executable("rex") == 1 then
      vim.system({ "rex", "focus", rex_direction })
    end
  end
end

map("n", "<C-h>", navigate("h", "TmuxNavigateLeft", "left"), { desc = "Go to Left Window" })
map("n", "<C-j>", navigate("j", "TmuxNavigateDown", "down"), { desc = "Go to Lower Window" })
map("n", "<C-k>", navigate("k", "TmuxNavigateUp", "up"), { desc = "Go to Upper Window" })
map("n", "<C-l>", navigate("l", "TmuxNavigateRight", "right"), { desc = "Go to Right Window" })
