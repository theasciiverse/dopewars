/* Asciiverse, Windows only: upstream's Windows start code (src/winmain.c)
 * always asks the graphical client first and falls back to the curses
 * client when it returns FALSE; built without the graphical client
 * (--disable-gui-client, as everywhere in av), GtkLoop() is missing. This
 * is that client being unavailable, so dopewars plays in the terminal.
 * (The types are GLib's and Windows': gboolean is an int, the rest are
 * pointers.) */
#include <stdio.h>

int GtkLoop(void *hInstance, void *hPrevInstance, void *cmdline,
            int ReturnOnFail)
{
	(void)hInstance; (void)hPrevInstance; (void)cmdline;
	if (!ReturnOnFail)
		fprintf(stderr, "dopewars: this build has no graphical client; "
		        "it plays in the terminal\n");
	return 0;
}
