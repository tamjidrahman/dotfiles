-- Migrated from ~/.tmux.conf (prefix ctrl+space)
rex.bind("ctrl+space>r", "client.config.reload")
rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })
rex.bind("ctrl+space>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+space>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+space>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+space>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+space>shift+h", "pane.split", { direction = "down" })
rex.bind("ctrl+space>shift+v", "pane.split", { direction = "right" })

-- Migrated from iTerm2 profile "Default" Keyboard Map (single-byte hex codes)
rex.bind("ctrl+2", "pane.send_key", { key = "ctrl+shift+2" })  -- 0x00
rex.bind("ctrl+3", "pane.send_key", { key = "esc" })           -- 0x1b
rex.bind("ctrl+4", "pane.send_key", { key = "ctrl+\\" })       -- 0x1c
rex.bind("ctrl+5", "pane.send_key", { key = "ctrl+]" })        -- 0x1d
rex.bind("ctrl+6", "pane.send_key", { key = "ctrl+shift+6" })  -- 0x1e
rex.bind("ctrl+7", "pane.send_key", { key = "ctrl+shift+-" })  -- 0x1f
rex.bind("ctrl+-", "pane.send_key", { key = "ctrl+shift+-" })  -- 0x1f
rex.bind("ctrl+8", "pane.send_key", { key = "backspace" })     -- 0x7f

-- tmux's stock prefix bindings (not in ~/.tmux.conf, but on by default in tmux)
rex.bind("ctrl+space>c", "client.tab.new")                                   -- new-window
rex.bind("ctrl+space>n", "client.tab.next")                                  -- next-window
rex.bind("ctrl+space>p", "client.tab.previous")                              -- previous-window
rex.bind("ctrl+space>,", "client.tab.rename")                                -- rename-window
rex.bind("ctrl+space>shift+7", "client.tab.close")                           -- & kill-window
rex.bind("ctrl+space>shift+5", "pane.split", { direction = "right" })        -- % split-window -h
rex.bind("ctrl+space>shift+'", "pane.split", { direction = "down" })         -- " split-window -v
rex.bind("ctrl+space>x", "client.tab.close")                                -- close the tab (tmux default is kill-pane; cmd+w still closes a pane)
rex.bind("ctrl+space>shift+x", "session.close")                              -- close the whole session
rex.bind("ctrl+space>z", "pane.zoom")                                        -- resize-pane -Z
rex.bind("ctrl+space>o", "pane.focus_next")                                  -- select-pane -t :.+
rex.bind("ctrl+space>shift+1", "pane.move_to_new_tab")                       -- ! break-pane
rex.bind("ctrl+space>shift+e", "pane.balance")                               -- E select-layout -E
rex.bind("ctrl+space>[", "pane.copy_mode.enter")                             -- copy-mode
rex.bind("ctrl+space>shift+c", "session.new")                                -- C new-session
rex.bind("ctrl+space>s", "session.switch")                                   -- choose-tree -s
rex.bind("ctrl+space>w", "pane.go_to")                                       -- choose-tree -w
rex.bind("ctrl+space>shift+4", "session.rename")                             -- $ rename-session
rex.bind("ctrl+space>shift+9", "session.previous")                           -- ( switch-client -p
rex.bind("ctrl+space>shift+0", "session.next")                               -- ) switch-client -n
rex.bind("ctrl+space>shift+;", "client.palette.toggle")                      -- : command-prompt
rex.bind("ctrl+space>left", "pane.focus", { direction = "left" })            -- select-pane -L
rex.bind("ctrl+space>right", "pane.focus", { direction = "right" })          -- select-pane -R
rex.bind("ctrl+space>up", "pane.focus", { direction = "up" })                -- select-pane -U
rex.bind("ctrl+space>down", "pane.focus", { direction = "down" })            -- select-pane -D
rex.bind("ctrl+space>ctrl+left", "pane.resize", { direction = "left" })      -- resize-pane -L
rex.bind("ctrl+space>ctrl+right", "pane.resize", { direction = "right" })    -- resize-pane -R
rex.bind("ctrl+space>ctrl+up", "pane.resize", { direction = "up" })          -- resize-pane -U
rex.bind("ctrl+space>ctrl+down", "pane.resize", { direction = "down" })      -- resize-pane -D
-- select-window -t 0..9: tmux numbers windows from 0, Rex numbers tabs from 1
for i = 0, 9 do
  rex.bind("ctrl+space>" .. i, "client.tab.goto", { index = i + 1 })
end

-- vim-tmux-navigator, Rex edition: ctrl+h/j/k/l moves between panes.
-- If the pane is running (n)vim, the key goes to vim instead (vim moves between
-- its own splits, and calls `rex focus` at its edge — see nvim keymaps.lua).
-- If there's no pane that way, the key also goes through, so ctrl+l still
-- clears the screen, ctrl+k still kills the line, etc.
local vim_programs = { vim = true, nvim = true, vi = true, view = true, vimdiff = true }

local function is_vim()
  local ok, info = pcall(rex.block.call, "com.superlogical.terminal", "process", {})
  if not ok or type(info) ~= "table" or type(info.foreground) ~= "table" then
    return false
  end
  return vim_programs[info.foreground.name or ""] == true
end

local function navigate(direction)
  return function(ctx, ev)
    if is_vim() then
      return false -- let vim handle it
    end
    local before = rex.session.view{}.revision
    local after = rex.session.focus_direction{ direction = direction }.revision
    return after ~= before -- nothing moved: pass the key to the program
  end
end

rex.bind("ctrl+h", navigate("left"))
rex.bind("ctrl+j", navigate("down"))
rex.bind("ctrl+k", navigate("up"))
rex.bind("ctrl+l", navigate("right"))
