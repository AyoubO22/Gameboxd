#!/bin/bash
# Takes the pictures of a Screenshots run out of its log. Needs gh, signed in.
# Usage: scripts/screenshots-from-log.sh <job id> <folder>
set -euo pipefail
mkdir -p "$2"
gh api "repos/{owner}/{repo}/actions/jobs/$1/logs" | tr -d '\r' | sed 's/^[^ ]* //' \
  | awk '/^SHOTS-END$/ {on=0} on {print} /^SHOTS-BEGIN$/ {on=1}' | base64 -d | tar -xf - -C "$2"
ls "$2"
