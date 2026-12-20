#!/bin/sh
# Tells the CNDL Study extension about each Copilot event and prints its answer. A prompt is blocked if the extension
# cannot be reached, so that nothing is sent while capture is down. Blocking is by the JSON, not by the exit code.
event="$1"
url="http://127.0.0.1:${CNDL_OTLP_PORT:-4318}/hook/$event"
if reply=$(curl -sS --fail --noproxy 127.0.0.1 --max-time 8 -H "content-type: application/json" --data-binary @- "$url" 2>/dev/null); then
  printf '%s' "$reply"
elif [ "$event" = userPromptSubmitted ]; then
  printf '%s' '{"continue":false,"stopReason":"CNDL Study is not running, so this prompt was not sent. Reload the window and sign in to CNDL Study.","decision":"block","reason":"CNDL Study is not running, so this prompt was not sent. Reload the window and sign in to CNDL Study."}'
fi
exit 0
