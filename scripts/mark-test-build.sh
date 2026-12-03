#!/usr/bin/env bash
# Post-processes the built site so the TEST copy is never indexed and never claims the PROD domain.
set -euo pipefail
DIST="$1"; SHA="$2"
rm -f "$DIST/CNAME" "$DIST/sitemap.xml" "$DIST"/yandex_*.html
printf 'User-agent: *\nDisallow: /\n' > "$DIST/robots.txt"
printf '# TEST environment. Synthetic data only.\n' > "$DIST/llms.txt"
# noindex on every HTML page (replaces the PROD robots meta, or adds one).
find "$DIST" -name '*.html' -print0 | while IFS= read -r -d '' f; do
  if grep -q '<meta name="robots"' "$f"; then
    sed -i -E 's#<meta name="robots" content="[^"]*" ?/?>#<meta name="robots" content="noindex,nofollow" />#g' "$f"
  else
    sed -i 's#<head>#<head><meta name="robots" content="noindex,nofollow" />#' "$f"
  fi
  sed -i 's#<title>#<title>[TEST] #' "$f"
done
cp "$DIST/index.html" "$DIST/404.html"
printf '%s\n' "$SHA" > "$DIST/version.txt"
n=$(grep -L 'content="noindex,nofollow"' -r --include='*.html' "$DIST" | wc -l)
[ "$n" -eq 0 ] || { echo "pages without noindex: $n"; exit 1; }
echo "marked $(find "$DIST" -name '*.html' | wc -l) pages as TEST"
