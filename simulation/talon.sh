SAM=$1
FA=$2
GTF=$3
ROOT=$4

echo "dataset,description,platform,$ROOT/$SAM.tweak.talon_labeled.sam" > $SAM.tweak.talon.csv
python3 $(which talon_initialize_database) --f $GTF --a $SAM.gtf --g $SAM.fa --o $SAM.tweak.talon
python3 $(which talon_label_reads) --f $SAM --g $FA --t 16 --ar 20 --deleteTmp --o $SAM.tweak.talon
python3 $(which talon) --f $SAM.tweak.talon.csv --db $SAM.tweak.talon.db --build $SAM.fa --o $SAM.tweak.talon
python3 $(which talon_summarize) --db $SAM.tweak.talon.db --v --o $SAM.tweak.talon
python3 $(which talon_abundance) --db $SAM.tweak.talon.db --a $SAM.gtf --build $SAM.fa --o $SAM.tweak.talon
python3 $(which talon_filter_transcripts) --db $SAM.tweak.talon.db -a $SAM.gtf --maxFracA 0.5 --minCount 5 --minDatasets 1 --o $SAM.tweak.talon.filtered.trans.csv
python3 $(which talon_create_GTF) --db $SAM.tweak.talon.db --whitelist $SAM.tweak.talon.filtered.trans.csv -a $SAM.gtf --build $SAM.fa --o $SAM.tweak.filtered.trans
rm -rf $ROOT/$SAM.tweak.talon_labeled.sam
