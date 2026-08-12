#!/usr/bin/env bash
# Download the USENIX paper PDFs listed in README.md and extract their text.
#
# This prepares the git-ignored papers/ working directory that the review
# workflow (see REVIEW.md) depends on:
#   papers/pdf/<name>.pdf   raw downloaded PDFs
#   papers/txt/<name>.txt   plain-text extraction (via pdftotext)
#
# The script is idempotent: already-downloaded PDFs and already-extracted
# text files are skipped, so it is safe to re-run and safe to use as the
# Cloud Agent `install` command.
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
README="${REPO_ROOT}/README.md"
PDF_DIR="${REPO_ROOT}/papers/pdf"
TXT_DIR="${REPO_ROOT}/papers/txt"

if ! command -v pdftotext >/dev/null 2>&1; then
  echo "ERROR: pdftotext not found. Install poppler-utils (see .cursor/Dockerfile)." >&2
  exit 1
fi

if [[ ! -f "${README}" ]]; then
  echo "ERROR: README.md not found at ${README}" >&2
  exit 1
fi

mkdir -p "${PDF_DIR}" "${TXT_DIR}"

# Pull every https .pdf URL out of the README (ignores non-PDF links and any
# trailing whitespace). Deduplicate while preserving order.
mapfile -t URLS < <(grep -oE 'https://[^[:space:]]+\.pdf' "${README}" | awk '!seen[$0]++')

if [[ "${#URLS[@]}" -eq 0 ]]; then
  echo "ERROR: no .pdf URLs found in ${README}" >&2
  exit 1
fi

echo "Found ${#URLS[@]} PDF URLs in README.md"

downloaded=0
extracted=0
failed=0

for url in "${URLS[@]}"; do
  name="$(basename "${url}")"
  pdf="${PDF_DIR}/${name}"
  txt="${TXT_DIR}/${name%.pdf}.txt"

  if [[ -s "${pdf}" ]]; then
    echo "  [skip download] ${name}"
  else
    echo "  [download] ${name}"
    if ! curl -fsSL --retry 4 --retry-delay 3 --retry-connrefused \
         --max-time 180 -o "${pdf}.part" "${url}"; then
      echo "    WARN: failed to download ${url}" >&2
      rm -f "${pdf}.part"
      failed=$((failed + 1))
      continue
    fi
    mv "${pdf}.part" "${pdf}"
    downloaded=$((downloaded + 1))
  fi

  if [[ -s "${txt}" ]]; then
    echo "  [skip extract]  ${name%.pdf}.txt"
  else
    if pdftotext "${pdf}" "${txt}" 2>/dev/null && [[ -s "${txt}" ]]; then
      extracted=$((extracted + 1))
    else
      echo "    WARN: failed to extract text from ${name}" >&2
      rm -f "${txt}"
      failed=$((failed + 1))
    fi
  fi
done

pdf_count="$(find "${PDF_DIR}" -maxdepth 1 -name '*.pdf' | wc -l | tr -d ' ')"
txt_count="$(find "${TXT_DIR}" -maxdepth 1 -name '*.txt' | wc -l | tr -d ' ')"

echo
echo "Summary: ${downloaded} newly downloaded, ${extracted} newly extracted, ${failed} failed this run."
echo "Corpus now: ${pdf_count} PDFs in papers/pdf, ${txt_count} text files in papers/txt."

# Only hard-fail if nothing at all is available (e.g. broken network),
# so individual server-side 404s do not block environment setup.
if [[ "${pdf_count}" -eq 0 ]]; then
  echo "ERROR: no PDFs were downloaded; check network access to www.usenix.org." >&2
  exit 1
fi
