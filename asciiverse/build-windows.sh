#!/bin/sh
# Windows (MSYS2, CC set): the curses client the way upstream builds its
# Windows edition (configure --enable-nativewin32: its own console curses,
# src/cursesport, Winsock, the high score file in %APPDATA%), with the
# options of the other av builds ($CONFIGURE: no GUI client, no plugins;
# but the server window, as upstream's Windows code needs it),
# GLib and curl linked statically, and as a console program (-mconsole), so
# it runs in the terminal it was started from instead of opening a window.
set -eu
cd "$(dirname "$0")/.."
# upstream's Windows start code needs GtkLoop(): asciiverse/win/no-gui-client.c
mkdir -p build
"$CC" -O2 -c asciiverse/win/no-gui-client.c -o build/no-gui-client.o
export LIBS="$(cygpath -m "$PWD/build/no-gui-client.o") $(pkg-config --static --libs glib-2.0)"
export LIBCURL="$(pkg-config --static --libs libcurl)"
export LIBCURL_CPPFLAGS="$(pkg-config --cflags libcurl) -DCURL_STATICLIB"
# shellcheck disable=SC2086
# upstream's Windows code only builds with its server window, used with -s
./autogen.sh $CONFIGURE --enable-nativewin32 --enable-gui-server \
  CPPFLAGS="-DGLIB_STATIC_COMPILATION -DCURL_STATICLIB" \
  LDFLAGS="-static -s -mconsole"
make -j"$(nproc)"
ls -l src/dopewars.exe
