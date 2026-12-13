#!/bin/bash
# Removes TaskMinder from Applications. Your tasks, reminders and timers are kept.
#   curl -fsSL https://raw.githubusercontent.com/CDAVIO/TaskMinder/main/uninstall.sh | bash
# To remove your data as well:
#   curl -fsSL https://raw.githubusercontent.com/CDAVIO/TaskMinder/main/uninstall.sh | bash -s -- --delete-data
set -euo pipefail

APP="/Applications/TaskMinder.app"
DATA="$HOME/Library/Application Support/TaskMinder"

pkill -x TaskMinder 2>/dev/null && sleep 1 || true

if [ -d "$APP" ]; then
  rm -rf "$APP"
  echo "TaskMinder was removed from Applications."
else
  echo "TaskMinder is not in Applications."
fi

if [ "${1:-}" = "--delete-data" ]; then
  rm -rf "$DATA"
  defaults delete local.taskminder.app 2>/dev/null || true
  echo "Your tasks, reminders, timers and settings were deleted."
else
  echo "Your tasks, reminders and timers were kept in:"
  echo "  $DATA"
  echo "Run the command again with  -s -- --delete-data  at the end to delete them too."
fi
