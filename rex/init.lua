-- Migrato da tmux (~/.config/tmux/tmux.conf) e Ghostty (~/.config/ghostty/config)

-- Su ogni Mac configura queste preferenze a mano in Rex > Settings.
--
-- Interface > Toolbar
--   Schede orizzontali in alto, barra sempre visibile (Always show)
-- Interface > Pane headers
--   Show on hover (titolo e controlli al passaggio del mouse)
--
-- Terminal > Typography
--   Terminal font:  JetBrains Mono
--   Font size:      14.5
--   Line height:    +17%   (in Ghostty: adjust-cell-height = 8)
-- Terminal > Advanced Font Settings
--   Character spacing: -1  (in Ghostty: adjust-cell-width = -1)
--   Font smoothing:    off
--
-- Themes > Import Theme
--   Apri /Applications/Ghostty.app/Contents/Resources/ghostty/themes/
--   e importa il tema corrispondente a DEV_THEME in ~/.zshrc su questo Mac.
--     nord        → Nord
--     catppuccin  → Catppuccin Frappe
--   Seleziona il tema importato in Dark Mode > Dark theme.

-- Cmd+K pulisce il terminale. Ctrl+Shift+K apre il selettore di sessioni
-- (Cmd fisico+Shift+K con Karabiner).
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("ctrl+shift+k", "session.switch")
rex.bind("ctrl+shift+p", "client.palette.toggle")
rex.bind("ctrl+.", "client.sidebar.activity.toggle")

-- Prefisso come in tmux. Premi Ctrl+A, poi il secondo tasto.
-- Ctrl+A due volte invia Ctrl+A alla shell.
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>r", "client.config.reload")
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>s", "pane.split", { direction = "down" })
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })

-- Dopo Ctrl+A, z ingrandisce il pannello o lo ripristina.
-- Shift+X chiude solo il pannello attivo (x chiude l'intera scheda).
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>shift+x", "pane.close")

-- Alt + freccia ridimensiona il pannello senza prefisso.
rex.bind("alt+up", "pane.resize", { amount = 3, direction = "up" })
rex.bind("alt+down", "pane.resize", { amount = 3, direction = "down" })
rex.bind("alt+left", "pane.resize", { amount = 3, direction = "left" })
rex.bind("alt+right", "pane.resize", { amount = 3, direction = "right" })

-- Ctrl+A seguito da 1–9 seleziona la scheda corrispondente.
for i = 1, 9 do
    rex.bind("ctrl+a>" .. i, "client.tab.goto", { index = i })
end

-- Dopo Ctrl+A, x chiude la scheda, n passa alla successiva e p alla precedente.
-- Per le sessioni, dopo Ctrl+A usa ( per la precedente e ) per la successiva.
-- Su Italian - Pro le parentesi si digitano con Shift+8 e Shift+9.
rex.bind("ctrl+a>x", "client.tab.close")
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>shift+8", "session.previous")
rex.bind("ctrl+a>shift+9", "session.next")

-- Copy mode in stile vim (come "bind m copy-mode" in tmux)
rex.bind("ctrl+a>m", "pane.copy_mode.enter")
