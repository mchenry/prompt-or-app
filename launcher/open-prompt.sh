#!/bin/bash
# Opens a new Claude Code session (in the Claude desktop app) on a folder, with a first message typed
# in that tells Claude to follow the prompt file in that folder. Works for any prompt: copy the
# launcher (the .app or the .bat) into a folder with a prompt file and double-click it.
#
#   launcher/open-prompt.sh [FOLDER]     (FOLDER defaults to the folder above this script)
#
# Which prompt file: Prompt.md if there is one (any capitalization, e.g. PROMPT.md); otherwise the
# only .md file in the folder that isn't README.md. (Only the folder itself is searched, not subfolders.)
# The first message: the text of first-message.txt if the folder has one; otherwise a standard
# message asking Claude to read the prompt file, follow it, and change no files.
#
# Uses the documented link claude://code/new?folder=...&q=... : Claude asks you to confirm the folder,
# and nothing is sent until you press Enter. The prompt stays in its file, so editing it changes what
# Claude does without rebuilding anything.
# Exit codes: 0 opened, 3 no Claude desktop app, 4 no prompt file, 5 several possible prompt files.
folder="${1:-$(cd "$(dirname "$0")/.." && pwd)}"

# Percent-encode, byte by byte, with nothing but bash (no Python needed).
enc() {
  local LC_ALL=C s="$1" out="" c i n
  for ((i = 0; i < ${#s}; i++)); do
    c="${s:i:1}"
    case "$c" in
      [a-zA-Z0-9.~_-]) out+="$c" ;;
      *) n=$(printf '%d' "'$c"); ((n < 0)) && n=$((n + 256)); out+=$(printf '%%%02X' "$n") ;;
    esac
  done
  printf '%s' "$out"
}

# Find the prompt file, keeping its real capitalization for the message.
shopt -s nullglob nocaseglob
prompt_file=""
candidates=()
for f in "$folder"/*.md; do
  b="$(basename "$f")"
  lower="$(printf '%s' "$b" | tr '[:upper:]' '[:lower:]')"
  [ "$lower" = "prompt.md" ] && prompt_file="$b"
  [ "$lower" = "readme.md" ] && continue
  candidates+=("$b")
done
if [ -z "$prompt_file" ]; then
  if [ ${#candidates[@]} -eq 0 ]; then
    echo "There's no prompt file next to this launcher. Put it in a folder with your prompt, saved as Prompt.md (or as the only .md file besides README.md)." >&2
    exit 4
  elif [ ${#candidates[@]} -gt 1 ]; then
    echo "This folder has several .md files, so it isn't clear which one is the prompt. Name the prompt Prompt.md." >&2
    exit 5
  fi
  prompt_file="${candidates[0]}"
fi

# The first message.
if [ -f "$folder/first-message.txt" ]; then
  message="$(cat "$folder/first-message.txt")"
else
  message="Please read \"$prompt_file\" in this folder. If it has a horizontal line, follow everything \
below that line as your instructions for this conversation; if not, follow the whole file. \
Don't change any files here. Then begin as those instructions say; if they don't say how to begin, \
tell me briefly what you can help with and ask me how to start."
fi

# Is the Claude desktop app installed? (open -Ra finds an app without launching it.)
if ! open -Ra Claude >/dev/null 2>&1; then
  exit 3
fi

open "claude://code/new?folder=$(enc "$folder")&q=$(enc "$message")"
