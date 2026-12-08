#!/usr/bin/env bash
# index.html が読み込む styles.css / script.js の版番号（?v=...）を、
# 各ファイルの中身から計算したハッシュ値に書き換える。
# 中身が変わった時だけ版番号が変わるので、何度実行しても安全（冪等）。
# Claude Code のフック（.claude/settings.json）から自動で実行される。
set -u
cd "$(dirname "$0")/.." || exit 0
[ -f index.html ] || exit 0
for f in styles.css script.js; do
  [ -f "$f" ] || continue
  v=$(sha256sum "$f" | cut -c1-10)
  esc=${f//./\\.}
  if grep -qE "${esc}\?v=[A-Za-z0-9]+" index.html; then
    sed -i -E "s#${esc}\?v=[A-Za-z0-9]+#${f}?v=${v}#g" index.html
  else
    sed -i -E "s#(href|src)=\"${esc}\"#\1=\"${f}?v=${v}\"#g" index.html
  fi
done
exit 0
