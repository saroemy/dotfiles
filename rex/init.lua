-- Migrato da tmux (~/.config/tmux/tmux.conf) e Ghostty (~/.config/ghostty/config)

-- Impostazioni dell'app da rifare a mano su un Mac nuovo: init.lua non può
-- impostarle, vivono nelle preferenze di Rex (Settings).
--
-- Settings > Terminal > Typography (come Ghostty: font-size 14.5, font predefinito)
--   Terminal font:  JetBrains Mono
--   Font size:      14.5
--   Line height:    +10%   (in Ghostty: adjust-cell-height = 8)
-- Settings > Terminal > Advanced Font Settings
--   Character spacing: -1  (in Ghostty: adjust-cell-width = -1)
--   Font smoothing:    off
-- Settings > Themes (in Ghostty: ghostty/theme-local, scelto da DEV_THEME)
--   Import Theme: /Applications/Ghostty.app/Contents/Resources/ghostty/themes/Catppuccin Frappe
--   Dark Mode > Dark theme: Catppuccin Frappe

-- cmd+k: pulisce il terminale; selettore di sessioni su ctrl+shift+k (cmd fisico+shift+k con Karabiner)
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("ctrl+shift+k", "session.switch")
rex.bind("ctrl+shift+p", "client.palette.toggle")
rex.bind("ctrl+.", "client.sidebar.activity.toggle")

-- tmux (prefix ctrl+a)
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>r", "client.config.reload")
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>s", "pane.split", { direction = "down" })
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("alt+up", "pane.resize", { amount = 3, direction = "up" })
rex.bind("alt+down", "pane.resize", { amount = 3, direction = "down" })
rex.bind("alt+left", "pane.resize", { amount = 3, direction = "left" })
rex.bind("alt+right", "pane.resize", { amount = 3, direction = "right" })

-- Navigazione tra pannelli senza prefix (come vim-tmux-navigator)
rex.bind("ctrl+h", "pane.focus", { direction = "left" })
rex.bind("ctrl+j", "pane.focus", { direction = "down" })
rex.bind("ctrl+k", "pane.focus", { direction = "up" })
rex.bind("ctrl+l", "pane.focus", { direction = "right" })

-- Schede (finestre tmux): chiudi e scorri con n/p; sessioni con ( ). Tastiera Italian - Pro: ( = shift+8, ) = shift+9
rex.bind("ctrl+a>x", "client.tab.close")
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>shift+8", "session.previous")
rex.bind("ctrl+a>shift+9", "session.next")

-- Copy mode in stile vim (come "bind m copy-mode" in tmux)
rex.bind("ctrl+a>m", "pane.copy_mode.enter")
