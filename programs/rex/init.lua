-- Key bindings carried over from tmux (see ../tmux.nix and the pain-control plugin
-- it loads). The tmux prefix, ctrl+a, starts each sequence.
--
-- Caps Lock reaches ctrl+a through Karabiner (see ../karabiner), which makes it
-- act as Control while Rex is frontmost.

-- Send the prefix through to the program: tmux `send-prefix`.
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Splits: tmux `bind-key v split-window -h` and `bind-key s split-window -v`.
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>s", "pane.split", { direction = "down" })

-- Everything below, down to the new tab binding, comes from pain-control.

-- Pane navigation: h/j/k/l and ctrl+h/j/k/l (`select-pane -L/-D/-U/-R`).
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>ctrl+h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>ctrl+j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>ctrl+k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>ctrl+l", "pane.focus", { direction = "right" })

-- Pane navigation with Caps Lock still held: Karabiner turns Caps Lock+h/j/k/l into
-- arrow keys, and tmux's stock prefix+arrow bindings (`select-pane`) caught them.
rex.bind("ctrl+a>left", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>down", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>up", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>right", "pane.focus", { direction = "right" })

-- Move the tab: < and > (`swap-window -d -t -1` / `+1`).
rex.bind("ctrl+a>shift+,", "client.tab.move", { direction = "backward" })
rex.bind("ctrl+a>shift+.", "client.tab.move", { direction = "forward" })

-- Resize the pane: H/J/K/L (`resize-pane -L/-D/-U/-R`).
rex.bind("ctrl+a>shift+h", "pane.resize", { direction = "left" })
rex.bind("ctrl+a>shift+j", "pane.resize", { direction = "down" })
rex.bind("ctrl+a>shift+k", "pane.resize", { direction = "up" })
rex.bind("ctrl+a>shift+l", "pane.resize", { direction = "right" })

-- Splits: | and % side by side, - and " one above the other.
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>shift+5", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>shift+'", "pane.split", { direction = "down" })

-- New tab: c (`new-window`).
rex.bind("ctrl+a>c", "client.tab.new")

-- The rest are tmux's stock bindings.

-- Zoom the pane: z (`resize-pane -Z`).
rex.bind("ctrl+a>z", "pane.zoom")

-- Even out the splits: E (`select-layout -E`).
rex.bind("ctrl+a>shift+e", "pane.balance")

-- Tabs (tmux windows): n and p for next and previous, `,` to rename, & to close
-- (`kill-window`), and ! to move the pane into a tab of its own (`break-pane`).
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>,", "client.tab.rename")
rex.bind("ctrl+a>shift+7", "client.tab.close")
rex.bind("ctrl+a>shift+1", "pane.move_to_new_tab")

-- Close the pane: x (`kill-pane`).
rex.bind("ctrl+a>x", "pane.close")

-- Open the session picker, same as cmd+k: w (`choose-tree -Zw`).
rex.bind("ctrl+a>w", "session.switch")

-- Move panes
rex.bind("ctrl+a>shift+[", "pane.move", { direction = "left" })
rex.bind("ctrl+a>shift+]", "pane.move", { direction = "right" })

-- Go to a tab: 0 to 9 (`select-window -t :=N`). tmux numbered windows from 0 and
-- Rex numbers tabs from 1, so each digit keeps its tmux position: 0 is the first
-- tab, 1 the second, ... 9 the tenth.
for n = 0, 9 do
	rex.bind("ctrl+a>" .. n, "client.tab.goto", { index = n + 1 })
end
