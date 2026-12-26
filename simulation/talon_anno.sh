SAM=$1
FA=$2
GTF=$3
ROOT=$4
ANNO=$5

echo "dataset,description,platform,$ROOT/$SAM.$ANNO.talon_labeled.sam" > $SAM.$ANNO.talon.csv
python3 $(which talon_initialize_database) --f $GTF --a $SAM.gtf --g $SAM.fa --o $SAM.$ANNO.talon
python3 $(which talon_label_reads) --f $SAM --g $FA --t 16 --ar 20 --deleteTmp --o $SAM.$ANNO.talon
python3 $(which talon) --f $SAM.$ANNO.talon.csv --db $SAM.$ANNO.talon.db --build $SAM.fa --o $SAM.$ANNO.talon
python3 $(which talon_summarize) --db $SAM.$ANNO.talon.db --v --o $SAM.$ANNO.talon
python3 $(which talon_abundance) --db $SAM.$ANNO.talon.db --a $SAM.gtf --build $SAM.fa --o $SAM.$ANNO.talon
python3 $(which talon_filter_transcripts) --db $SAM.$ANNO.talon.db -a $SAM.gtf --maxFracA 0.5 --minCount 5 --minDatasets 1 --o $SAM.$ANNO.talon.filtered.trans.csv
python3 $(which talon_create_GTF) --db $SAM.$ANNO.talon.db --whitelist $SAM.$ANNO.talon.filtered.trans.csv -a $SAM.gtf --build $SAM.fa --o $SAM.$ANNO.filtered.trans
rm -rf $ROOT/$SAM.$ANNO.talon_labeled.sam
