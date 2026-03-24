#!/usr/bin/env bash
# POSIX helper script to run the project using python3 or python
if command -v python3 >/dev/null 2>&1; then
  python3 main.py "$@"
elif command -v python >/dev/null 2>&1; then
  python main.py "$@"
else
  echo "Python 3.8+ not found. Install Python and ensure python or python3 is on PATH."
  exit 1
fi
