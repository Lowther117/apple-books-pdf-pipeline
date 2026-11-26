#!/bin/bash
# Double-click this file. The program itself is in the "app" folder; this only starts it.
TOP="$(cd "$(dirname "$0")" && pwd)" || exit 1
# Your manga folders sit beside this file (or in a "mangas" folder beside it), and the
# PDFs are written beside it too, exactly as before.
if [ -z "${MANGA_ROOT:-}" ]; then
  if [ -d "$TOP/mangas" ]; then export MANGA_ROOT="$TOP/mangas"; else export MANGA_ROOT="$TOP"; fi
fi
[ -n "${MANGA_OUTPUT:-}" ] || export MANGA_OUTPUT="$TOP/_Chunked_Apple_Books_PDFs"
exec /bin/bash "$TOP/app/Convert to PDF.command" "$@"
