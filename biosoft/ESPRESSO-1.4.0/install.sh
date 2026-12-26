#!/usr/bin/env bash
git clone https://github.com/Xinglab/espresso
mamba create \
    --prefix /data/TGS/miniconda3/envs/ESPRESSO \
    -c bioconda \
    -c conda-forge \
    python=3.8 \
    'perl>= 5.8' \
    perl-storable \
    'hmmer>=3.3.1' \
    'BLAST>=2.8.1' \
    'samtools>=1.6'
conda activate ESPRESSO
perl espresso/src/ESPRESSO_S.pl \
    -L test_samples.tsv \
    -F /data/yasim4/suppl_data_analysis/syq_article_simulation/ce11.fa \
    -A /data/yasim4/suppl_data_analysis/syq_article_simulation/ce11.ncbiRefSeq.gtf \
    -O test.d
perl espresso/src/ESPRESSO_C.pl \
    -I test.d \
    -F /data/yasim4/suppl_data_analysis/syq_article_simulation/ce11.fa \
    -X 0
perl espresso/src/ESPRESSO_Q.pl \
    -L test.d/test_samples.tsv.updated \
    -A /data/yasim4/suppl_data_analysis/syq_article_simulation/ce11.ncbiRefSeq.gtf
