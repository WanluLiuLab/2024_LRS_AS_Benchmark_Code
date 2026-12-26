#!/usr/bin/env bash
set -e
SHDIR="$(dirname "$(readlink -f "${0}")")"
eval "$(conda shell.bash hook)"
conda activate SQANTI3.env

export PYTHONPATH="${SHDIR}"/SQANTI3-src:"${SHDIR}"/cDNA_Cupcake-src:"${SHDIR}"/cDNA_Cupcake-src/sequence:"${PYTHONPATH}"

exec "${CONDA_PREFIX}"/bin/python3 "${SHDIR}"/SQANTI3-src/sqanti3_RulesFilter.py "${@}"
