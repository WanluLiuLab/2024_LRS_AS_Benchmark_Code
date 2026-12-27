#!/usr/bin/env bash
SHDIR="$(dirname "$(readlink -f "${0}")")"
cd "${SHDIR}" || exit 1
if [ -d "${HOME}"/miniconda3/ ]; then
    exit 0
fi
axel https://mirrors.tuna.tsinghua.edu.cn/anaconda/miniconda/Miniconda3-py38_4.10.3-Linux-x86_64.sh
bash ./Miniconda3-py38_4.10.3-Linux-x86_64.sh -b 
"${HOME}"/miniconda3/bin/conda init bash
"${HOME}"/miniconda3/bin/conda config --set auto_activate_base false

