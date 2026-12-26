for n in *CLR*bam;do sh isoquant_clr.sh ../ce11.fa ce11.ref_acc2.gtf $n 16;done
for m in *pbsim2*bam;do sh isoquant_nanopore.sh ../ce11.fa ce11.ref_acc2.gtf $m 16;done
