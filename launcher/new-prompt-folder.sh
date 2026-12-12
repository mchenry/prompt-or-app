#!/bin/bash
# Sets up a new folder for a prompt, with the launcher tooling copied in unchanged:
# Ask the Advisor.app, Ask the Advisor.bat, the launcher's source (main.applescript, build.sh,
# open-prompt.sh) and a .gitignore that keeps private/ out of git. This script itself isn't copied:
# only the advisor's folder needs it. It does not write the prompt or the README: add Prompt.md (and README.md) yourself, or let
# the advisor write them.
#
#   bash launcher/new-prompt-folder.sh DEST
#
# DEST must not exist yet, or be empty (a .git folder or .DS_Store is fine). Nothing is ever overwritten.
# Exit codes: 0 done, 2 no DEST given, 6 DEST is not an empty folder.
set -euo pipefail
src="$(cd "$(dirname "$0")/.." && pwd)"

if [ $# -ne 1 ] || [ -z "$1" ]; then
  echo "Usage: bash launcher/new-prompt-folder.sh DEST" >&2
  exit 2
fi
dest="$1"

if [ -e "$dest" ]; then
  if [ ! -d "$dest" ]; then
    echo "\"$dest\" exists and isn't a folder. Choose another name." >&2
    exit 6
  fi
  others="$(ls -A "$dest" | grep -v -x -e '.git' -e '.DS_Store' || true)"
  if [ -n "$others" ]; then
    echo "\"$dest\" already has files in it, so nothing was copied. Choose a new or empty folder." >&2
    exit 6
  fi
fi
mkdir -p "$dest"
dest="$(cd "$dest" && pwd)"

cp -R "$src/Ask the Advisor.app" "$dest/"
cp "$src/Ask the Advisor.bat" "$dest/"
mkdir "$dest/launcher"
cp "$src/launcher/main.applescript" "$src/launcher/build.sh" "$src/launcher/open-prompt.sh" "$dest/launcher/"
cat > "$dest/.gitignore" <<'EOF'
# macOS clutter
.DS_Store

# Your own documents and results: keep them in private/ so they stay out of git
private/
EOF

echo "Set up: $dest"
echo "Next: add Prompt.md (the prompt) and README.md to that folder."
