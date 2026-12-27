for i in 1 3 5 7 9;do for b in ce11_as_"${i}"*CCS*bam;do sh isoquant_ccs.sh ../ce11.fa ce11_as_"${i}".gtf $b 16;done;done
for i in 1 3 5 7 9;do for b in ce11_as_"${i}"*CLR*bam;do sh isoquant_clr.sh ../ce11.fa ce11_as_"${i}".gtf $b 16;done;done
for i in 1 3 5 7 9;do for b in ce11_as_"${i}"*pbsim2*bam;do sh isoquant_nanopore.sh ../ce11.fa ce11_as_"${i}".gtf $b 16;done;done

