#!/usr/bin/env bash
mamba create python=3.8 --prefix /data/TGS/miniconda3/envs/isotools
conda activate isotools
pip install isotools==0.3.4
