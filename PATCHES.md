# Asciiverse changes to dopewars

Upstream: Ben Webb's dopewars 1.7.0 (GPL-2.0-or-later). Only the curses
(text) client is built for the Asciiverse; the game's sources are
unchanged, everything ours is packaging.

- `.github/workflows/asciiverse-release.yml`: builds the curses client on a
  tag: static Linux (Alpine, x86-64 and ARM64), macOS (Intel and Apple
  silicon, the system's curl and ncurses, a static GLib), and since
  v1.7.0-av.2 Windows (x64 and ARM64). No GUI client, sound plugins or
  translations.
- README.md: how to play it with av, at the top.

## Windows (since v1.7.0-av.2)

`dopewars-<target>.zip` (`x86_64-pc-windows-gnu`, `aarch64-pc-windows-gnu`)
with `dopewars.exe`: upstream's own Windows edition
(`configure --enable-nativewin32`), built in MSYS2 with clang by
`asciiverse/build-windows.sh`, with GLib and curl linked statically. It
draws with upstream's console curses (`src/cursesport`), keeps its high
scores in `%LOCALAPPDATA%\dopewars` as upstream's Windows code does, and uses Winsock
for network play and the metaserver.

- It is linked as a console program (`-mconsole` after upstream's
  `-mwindows`), so it plays in the terminal it was started from instead of
  opening a console window of its own.
- No graphical client, as on the other platforms: upstream's Windows start
  code always tries it first, so `asciiverse/win/no-gui-client.c` stands in
  for `GtkLoop()` and reports it unavailable, and the curses client plays.
- The server window is built (`--enable-gui-server`): upstream's Windows
  code does not build without it. It only opens for a server (`-s`).
