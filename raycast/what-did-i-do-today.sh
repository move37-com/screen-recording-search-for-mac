#!/bin/bash
# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title What Did I Do Today
# @raycast.mode fullOutput
# Optional parameters:
# @raycast.packageName ReMynd
# Documentation:
# @raycast.description Today reconstructed from your screen history.
# @raycast.author ReMynd
# @raycast.authorURL https://remyndai.com/cli/

REMYND="${REMYND:-$HOME/.local/bin/remynd}"
if [[ ! -x "$REMYND" ]]; then
  echo "remynd CLI not found at $REMYND. In ReMynd, open Settings > Integrations and turn on the Claude or Codex & ChatGPT switch."
  exit 1
fi
"$REMYND" day "$(date +%F)"
