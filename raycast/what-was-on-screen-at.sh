#!/bin/bash
# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title What Was On Screen At
# @raycast.mode fullOutput
# Optional parameters:
# @raycast.packageName ReMynd
# @raycast.argument1 { "type": "text", "placeholder": "time, e.g. yesterday 14:30" }
# Documentation:
# @raycast.description The window in focus at a moment, and the screen text 4 minutes either side.
# @raycast.author ReMynd
# @raycast.authorURL https://remyndai.com/cli/

REMYND="${REMYND:-$HOME/.local/bin/remynd}"
if [[ ! -x "$REMYND" ]]; then
  echo "remynd CLI not found at $REMYND. In ReMynd, open Settings > Integrations and turn on the Claude or Codex & ChatGPT switch."
  exit 1
fi
"$REMYND" moment "$1" 4
