#!/bin/sh
# The tools file questions are graded with: Icarus Verilog (and its vvp), a C compiler and Python. Runs once, when the
# codespace is created. Safe to run again.
set -e
if command -v iverilog >/dev/null 2>&1 && command -v gcc >/dev/null 2>&1 && command -v python3 >/dev/null 2>&1; then
  exit 0
fi
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends iverilog build-essential python3
