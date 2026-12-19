#!/bin/sh
# Installs the course extension from the VSIX beside this script. Releases will replace this with a download.
vsix="$(dirname "$0")/cndl-study.vsix"
if [ ! -f "$vsix" ]; then
  echo "No $vsix: build it with 'pnpm --filter cndl-study package' and copy it here."
  exit 0
fi
code --install-extension "$vsix" --force
