#!/bin/bash
# Builds the Mac launcher from main.applescript and open-prompt.sh, using macOS's own osacompile
# (nothing to install). Run again after changing either file.
#
#   bash launcher/build.sh ["App Name"]     (default: "Ask the Advisor"; built in the folder above)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
name="${1:-Ask the Advisor}"
app="$(cd "$here/.." && pwd)/$name.app"
rm -rf "$app"
osacompile -o "$app" "$here/main.applescript"
cp "$here/open-prompt.sh" "$app/Contents/Resources/open-prompt.sh"
chmod +x "$app/Contents/Resources/open-prompt.sh"
codesign --force --sign - "$app" >/dev/null 2>&1 || true   # ad-hoc signature
echo "Built: $app"
