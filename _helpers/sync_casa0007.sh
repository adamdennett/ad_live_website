#!/usr/bin/env bash
# Copy the locally rendered CASA0007 Quantitative Methods site into
# teaching/casa0007/site/, where it is served as a static resource at
# adamdennett.co.uk/teaching/casa0007/site/.
#
# Render the course first, from an up-to-date main:
#   cd E:/Quant_Methods && git checkout main && git pull && ./render-local.sh render
# then run this from the ad_live_website root and commit teaching/casa0007/site.
#
# renv/ and _freeze/ are build leftovers inside Quant_Methods/_site that no page
# links to, so they are left out.
set -euo pipefail

SRC="${1:-E:/Quant_Methods/_site}"
DEST="teaching/casa0007/site"

[ -f "$SRC/index.html" ] || { echo "No rendered site at $SRC" >&2; exit 1; }

# /MIR makes DEST an exact mirror (deletes files no longer in SRC).
# robocopy exit codes below 8 mean success.
MSYS_NO_PATHCONV=1 robocopy "$SRC" "$DEST" /MIR /XD renv _freeze /NFL /NDL /NJH /NP || [ $? -lt 8 ]

echo "Synced $(find "$DEST" -type f | wc -l) files ($(du -sh "$DEST" | cut -f1)) into $DEST"
