#!/usr/bin/env bash
SHDIR="$(dirname "$(readlink -f "${0}")")"
cd "${SHDIR}" || exit 1
rsync -aP hgdownload.soe.ucsc.edu::genome/admin/exe/linux.x86_64.v385/ ./
