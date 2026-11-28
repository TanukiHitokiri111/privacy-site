#!/usr/bin/env bash
main() {
  set -euo pipefail
  REPO="${REPO:-/opt/paranoiaprivacy}"
  DEST="${DEST:-/var/www/paranoiaprivacy}"

  if [ "${PULL:-1}" = 1 ]; then
    echo "[1/4] pulling latest"
    git -C "$REPO" pull --ff-only
  else
    echo "[1/4] skipping pull (PULL=0)"
  fi

  echo "[2/4] publishing to $DEST"
  mkdir -p "$DEST"
  ( cd "$REPO" && find . -mindepth 1 -maxdepth 1 \
      ! -name fonts ! -name '.git' ! -name '.git*' \
      -exec cp -a {} "$DEST/" \; )
  [ -d "$DEST/fonts" ] || cp -a "$REPO/fonts" "$DEST/fonts"

  echo "[3/4] cache-busting the stylesheet link"
  V="$(date +%s)"
  sed -i -E "s|href=\"style.css[^\"]*\"|href=\"style.css?v=$V\"|g; s|href=\"/favicon.ico[^\"]*\"|href=\"/favicon.ico?v=$V\"|g; s|src=\"button.svg[^\"]*\"|src=\"button.svg?v=$V\"|g; s|src=\"button-0807.svg[^\"]*\"|src=\"button-0807.svg?v=$V\"|g" "$DEST"/*.html

  echo "[4/4] done. now serving:"
  ls -1 "$DEST" | grep -E '\.(html|css|svg)$' | sed 's/^/  /'
}
main "$@"
