FA=$1
GTF=$2
BAM=$3
CORE=$4
mkdir "${BAM}"_isoquant_guided
isoquant.py -d nanopore --report_novel_unspliced true --reference $FA --bam $BAM --complete_genedb --genedb $GTF -t $CORE --output "${BAM}"_isoquant_guided --prefix "${BAM}"_isoquant_guided
mkdir "${BAM}"_isoquant_unguided
isoquant.py -d nanopore --report_novel_unspliced true --reference $FA --bam $BAM -t $CORE --output "${BAM}"_isoquant_unguided --prefix "${BAM}"_isoquant_unguided

