#!/bin/bash

SOURCE_PATH=$(dirname "$0")
source "$SOURCE_PATH/utils.sh"

LABEL="com.$(whoami).dev-cleanup"

printf "Removing dev-cleanup...\n"
if [[ "$OS_TYPE" == "macos" ]]; then
  launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null
  rm -f "$HOME/Library/LaunchAgents/$LABEL.plist"
fi
rm -f "$HOME/.local/bin/dev-cleanup"
for file in "$PROFILE_FILE" "$HOME/.zshenv"; do
  if [ -f "$file" ]; then
    sed_inplace '/^## Nx cache cap per worktree (dev-cleanup) ##$/d' "$file"
    sed_inplace '/^export NX_MAX_CACHE_SIZE=/d' "$file"
  fi
done
printf "dev-cleanup removed!\n\n"
