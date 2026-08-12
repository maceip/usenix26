# Base image for the usenix26 paper-review workspace.
#
# The repository has no application to build; the development flow is to
# download the USENIX paper PDFs listed in README.md and extract their text
# for review (see REVIEW.md). That only needs a downloader (curl) and a PDF
# text extractor (pdftotext, from poppler-utils), plus git and python3 for
# ad-hoc analysis.
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git \
        poppler-utils \
        python3 \
    && rm -rf /var/lib/apt/lists/*

# ubuntu:24.04 ships a non-root "ubuntu" user (uid 1000); run as it.
USER ubuntu
