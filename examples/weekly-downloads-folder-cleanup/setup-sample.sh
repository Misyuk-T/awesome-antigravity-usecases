#!/usr/bin/env bash
# Build a small fake Downloads folder for the weekly cleanup recipe.
# Usage: ./setup-sample.sh [target-dir]   (default: /tmp/sample-downloads)
set -euo pipefail

target="${1:-/tmp/sample-downloads}"

# Never write into an existing folder, so real files cannot be overwritten.
if [ -e "$target" ]; then
  echo "Stopped: $target already exists. Remove it or pass another path." >&2
  exit 1
fi

# Timestamp for `touch -t`, N days back (BSD date on macOS, GNU date on Linux).
days_ago() {
  date -v-"$1"d +%Y%m%d%H%M 2>/dev/null || date -d "$1 days ago" +%Y%m%d%H%M
}

mkdir -p -- "$target"
cd -- "$target"

# Old installers: should move.
printf 'fake installer: app\n' > old-app-installer.dmg
printf 'fake installer: tool\n' > old-tool-setup.pkg

# Exact duplicates: "report (1).pdf" should move, report.pdf should stay.
printf '%%PDF-1.4\n%% synthetic quarterly report\n%%%%EOF\n' > report.pdf
cp report.pdf 'report (1).pdf'

# Active files with today's date: must not move.
printf 'Notes from today.\n' > meeting-notes.txt
printf 'item,amount\nexample,100\n' > budget-draft.csv

touch -t "$(days_ago 45)" old-app-installer.dmg old-tool-setup.pkg
touch -t "$(days_ago 30)" report.pdf 'report (1).pdf'

echo "Sample folder ready: $target"
ls -l
