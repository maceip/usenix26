#!/usr/bin/env bash
# Cloud Agent `install` command for the usenix26 paper-review workspace.
#
# This repo has no application to build; the development flow is to download the
# USENIX paper PDFs listed in README.md and extract their text for review
# (see REVIEW.md). This bootstrap:
#   1. ensures poppler-utils (pdftotext) is installed, and
#   2. downloads the PDFs and extracts their text into the git-ignored papers/.
#
# It is idempotent and self-healing: it skips the apt step when pdftotext is
# already present (e.g. baked into the environment snapshot) and skips files it
# has already downloaded/extracted, so it is safe to re-run on every boot.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if ! command -v pdftotext >/dev/null 2>&1; then
  echo "pdftotext not found; installing poppler-utils..."
  sudo apt-get update
  sudo apt-get install -y --no-install-recommends poppler-utils ca-certificates
fi

exec "${REPO_ROOT}/scripts/fetch-papers.sh"
