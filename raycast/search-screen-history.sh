#!/bin/bash
# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Search Screen History
# @raycast.mode fullOutput
# Optional parameters:
# @raycast.packageName ReMynd
# @raycast.argument1 { "type": "text", "placeholder": "words you saw" }
# Documentation:
# @raycast.description Full-text search of what has been on your screen, newest first.
# @raycast.author ReMynd
# @raycast.authorURL https://remyndai.com/cli/

REMYND="${REMYND:-$HOME/.local/bin/remynd}"
if [[ ! -x "$REMYND" ]]; then
  echo "remynd CLI not found at $REMYND. In ReMynd, open Settings > Integrations and turn on the Claude or Codex & ChatGPT switch."
  exit 1
fi
"$REMYND" search "$1" 40
