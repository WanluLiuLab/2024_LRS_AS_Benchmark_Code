from  isotools import Transcriptome
from isotools import __version__ as isotools_version
import logging
# set up logging
logging.basicConfig(format='%(levelname)s:%(message)s', level=logging.INFO)
logger=logging.getLogger('isotools')
logger.info(f'This is isootools version {isotools_version}')


annotation_fn=f'/data/yasim4/suppl_data_analysis/syq_article_simulation/ce11.ncbiRefSeq.gtf'

#create the IsoTools transcriptome object from the reference annotation
isoseq=Transcriptome.from_reference(annotation_fn)
isoseq.add_sample_from_bam(
    fn="/data/yasim4/suppl_data_analysis/syq_article_simulation/diff_read_depth/ce11_as_2_isoform_depth_40_pbsim3_RSII_CCS.fq.sam.bam",
    sample_name="NA",
    group="NA",
)
query_string = 'SUBSTANTIAL and not (NOVEL_TRANSCRIPT and UNSPLICED)'
isoseq.write_gtf(
    f'test_out.gtf',
    source='isoseq',
    min_coverage=5,
    gzip=False,
    query=query_string
)
