eval "$(conda shell.bash hook)"
FQ=$1
FA=$2
GTF=$3
BAM=$4
ANNO=$5

#stringtie2
conda activate stringtie
stringtie -L -G $GTF -o $BAM.$ANNO.stringtie_guide.gtf $BAM -p 32
#stringtie -L -o $BAM.$ANNO.stringtie_unguide.gtf $BAM -p 32
conda deactivate
#FLAMES
conda activate FLAMES
mkdir $BAM.$ANNO.FLAMES
touch $BAM.$ANNO.FLAMES/merged.fastq.gz
sh ~/biosoft_yuzj_jiashan/FLAMES-1.0/bulk_long_pipeline.py.sh --gff3 $GTF -b $BAM --config ~/biosoft_yuzj_jiashan/FLAMES-1.0/config.json -f $FA -o $BAM.$ANNO.FLAMES
mkdir $BAM.$ANNO.FLAMES10
touch $BAM.$ANNO.FLAMES10/merged.fastq.gz
sh ~/biosoft_yuzj_jiashan/FLAMES-1.0/bulk_long_pipeline.py.sh --gff3 $GTF -b $BAM --config ~/biosoft_yuzj_jiashan/FLAMES-1.0/config_10.json -f $FA -o $BAM.$ANNO.FLAMES10
conda deactivate
#FLAIR
conda activate flair_env
#python2 ~/biosoft_yuzj_jiashan/flair-1.5/flair-src/bin/bam2Bed12.py -i $BAM > $BAM.bed12
sh ~/biosoft_yuzj_jiashan/flair-1.5/flair.py.sh correct -q $BAM.bed12 -g $FA -f $GTF -o $BAM.$ANNO.flair_guide
sh ~/biosoft_yuzj_jiashan/flair-1.5/flair.py.sh collapse -g $FA -r $FQ -q $BAM.$ANNO.flair_guide_all_corrected.bed -f $GTF -o $BAM.$ANNO.flair_guide -t 32
#sh ~/biosoft_yuzj_jiashan/flair-1.5/flair.py.sh collapse -g $FA -r $FQ -q $BAM.bed12 -o $BAM.$ANNO.flair_unguide -t 32
conda deactivate
#bambu
#Rscript ~/biosoft_yuzj_jiashan/bambu_unguide.R -b $BAM -f $FA -o $BAM.tweak.bambu_unguide
#Rscript ~/biosoft_yuzj_jiashan/bambu_guide.R -b $BAM -f $FA -g $GTF -o $BAM.tweak.bambu_guide
