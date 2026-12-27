FQ=$1
BAM=$2

sh ~/biosoft_yuzj_jiashan/freddie-latest/freddie_wrapper.sh freddie_split.py --reads $FQ --bam $BAM --outdir $FQ.freddie.split -t 22
sh ~/biosoft_yuzj_jiashan/freddie-latest/freddie_wrapper.sh freddie_segment.py -s $FQ.freddie.split --outdir $FQ.freddie.seg -t 22
sh ~/biosoft_yuzj_jiashan/freddie-latest/freddie_wrapper.sh freddie_cluster.py --segment-dir $FQ.freddie.seg --outdir $FQ.freddie.cluster
sh ~/biosoft_yuzj_jiashan/freddie-latest/freddie_wrapper.sh freddie_isoforms.py --split-dir $FQ.freddie.split --cluster-dir $FQ.freddie.cluster --output $FQ.freddie.gtf -t 22
rm -rf $FQ.freddie.split $FQ.freddie.seg $FQ.freddie.cluster
