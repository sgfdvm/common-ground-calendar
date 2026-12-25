#!/usr/bin/env bash
# Re-pull Common Ground events and rebuild the .ics files.
# The site's calendar changes, so re-run this whenever you want a fresh snapshot.
#
# common-ground.ics is always the newest pull. A dated copy also lands in
# archive/, and the run prints what was added, dropped, or retitled since
# the previous pull.
set -euo pipefail
cd "$(dirname "$0")"

# Retry so a brief DNS or network failure doesn't fail the whole daily run.
curl -fsSL --retry 5 --retry-delay 30 -H 'User-Agent: Mozilla/5.0' \
  'https://www.commongroundmeditation.org/api/calendar/events?timezone=America%2FChicago&limit=5000&offset=0' \
  -o events.json

node build-ics.js
