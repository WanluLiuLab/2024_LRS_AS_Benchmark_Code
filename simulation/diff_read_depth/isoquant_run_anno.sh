for i in 20 40 60 80 100;do for b in *depth_25*CCS*fq;do sh isoquant_ccs_anno.sh ../ce11.fa ./diff_anno/ref/$b.*"${i}".gtf $b.*bam 32 $b.$i.anno;done;done
for i in 20 40 60 80 100;do for b in *depth_25*CLR*fq;do sh isoquant_clr_anno.sh ../ce11.fa ./diff_anno/ref/$b.*"${i}".gtf $b.*bam 32 $b.$i.anno;done;done
for i in 20 40 60 80 100;do for b in *depth_25*pbsim2*fq;do sh isoquant_nanopore_anno.sh ../ce11.fa ./diff_anno/ref/$b.*"${i}".gtf $b.*bam 32 $b.$i.anno;done;done
