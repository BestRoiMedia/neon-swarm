#!/bin/sh
# Finder may start Terminal with a minimal PATH.
export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"
exec "$(dirname "$0")/neon-swarm" --choose
