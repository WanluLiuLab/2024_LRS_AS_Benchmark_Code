FA=$1
GTF=$2
BAM=$3
CORE=$4
OUT=$5
mkdir "${OUT}"_isoquant_guided
isoquant.py -d pacbio_ccs --fl_data --reference $FA --bam $BAM --complete_genedb --genedb $GTF -t $CORE --output "${OUT}"_isoquant_guided 

