#!/usr/bin/env bash
# Render the navigation diagrams that the README embeds.
# Requires node/npx and a local Chromium (set PUPPETEER_EXECUTABLE_PATH if it is not on PATH).
set -euo pipefail
cd "$(dirname "$0")"

export PUPPETEER_SKIP_DOWNLOAD=1

render() {
  local name="$1"
  local width="${2:-1500}"
  npx -y @mermaid-js/mermaid-cli@11 \
    -i "${name}.mmd" -o "${name}.svg" -b white
  npx -y @mermaid-js/mermaid-cli@11 \
    -i "${name}.mmd" -o "${name}.png" -b white -w "${width}" -s 2
}

render 03-navigation-flow 1500
render 04-create-evaluation 1500
render 05-verified-practice 1500

echo "OK: 03-navigation-flow / 04-create-evaluation / 05-verified-practice"
