FA=$1
GTF=$2
BAM=$3

mkdir $BAM.tweak.FLAMES1
touch $BAM.tweak.FLAMES1/merged.fastq.gz
sh ~/biosoft_yuzj_jiashan/FLAMES-1.0/bulk_long_pipeline.py.sh --gff3 $GTF -b $BAM --config ~/biosoft_yuzj_jiashan/FLAMES-1.0/config_acc.json -f $FA -o $BAM.tweak.FLAMES1
