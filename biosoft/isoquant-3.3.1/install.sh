#!/usr/bin/env bash
mamba create \
    --prefix /data/TGS/miniconda3/envs/isoquant \
    -c conda-forge \
    -c bioconda \
    isoquant
conda activate isoquant
isoquant.py \
    --reference /data/yasim4/suppl_data_analysis/syq_article_simulation/ce11.fa \
    --genedb /data/yasim4/suppl_data_analysis/syq_article_simulation/ce11.ncbiRefSeq.gtf \
    --bam /data/yasim4/suppl_data_analysis/syq_article_simulation/diff_read_depth/ce11_as_2_isoform_depth_40_pbsim3_RSII_CCS.fq.sam.bam \
    --data_type pacbio_ccs \
    -o test.out.d
