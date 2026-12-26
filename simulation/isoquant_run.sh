for i in *CCS*bam;do sh isoquant_ccs.sh ../ce11.fa ../ce11.ncbiRefSeq.gtf $i 32;done
for n in *CLR*bam;do sh isoquant_clr.sh ../ce11.fa ../ce11.ncbiRefSeq.gtf $n 32;done
for m in *pbsim2*bam;do sh isoquant_nanopore.sh ../ce11.fa ../ce11.ncbiRefSeq.gtf $m 32;done
