#!/usr/bin/env bash
# Cloudflare Pages 빌드: 압축된 배포본을 dist/ 에 만든다.
# Build command: bash build.sh   /   Build output directory: dist
# 환경변수 SITE_URL 을 주면 og/canonical 주소를 그 값으로 바꾼다.
set -euo pipefail
OLD_URL="https://s05o.github.io/hilton-points-calculator/"
SITE_URL="${SITE_URL:-$OLD_URL}"
rm -rf dist && mkdir -p dist
minify() {  # $1 = 원본, $2 = 출력
  mkdir -p "$(dirname "$2")"
  sed "s#${OLD_URL}#${SITE_URL}#g" "$1" > "$2.src"
  npx --yes html-minifier-terser@7.2.0 \
    --collapse-whitespace --remove-comments --minify-css true \
    --minify-js true -o "$2" "$2.src"
  rm "$2.src"
}
minify index.html dist/index.html
minify v2/index.html dist/v2/index.html
cp og.png _headers dist/
echo "built: $(wc -c < dist/index.html) bytes"
