#!/bin/bash
# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Where Did I Leave Off
# @raycast.mode fullOutput
# Optional parameters:
# @raycast.packageName ReMynd
# Documentation:
# @raycast.description Recent activity: the last 2 hours of activity and 30 minutes of screen text.
# @raycast.author ReMynd
# @raycast.authorURL https://remyndai.com/cli/

REMYND="${REMYND:-$HOME/.local/bin/remynd}"
if [[ ! -x "$REMYND" ]]; then
  echo "remynd CLI not found at $REMYND. In ReMynd, open Settings > Integrations and turn on the Claude or Codex & ChatGPT switch."
  exit 1
fi
"$REMYND" recent
