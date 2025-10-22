#!/usr/bin/env nextflow

include {FASTQC} from './modules/fastqc'
include {INDEX} from './modules/star_index'
include {PARSE_GTF} from './modules/parse_gtf'
include {ALIGN} from './modules/star_align'
include {MULTIQC} from './modules/multiqc'
include {VERSE} from './modules/verse'
include {CONCAT} from './modules/concat'

workflow {

    Channel.fromFilePairs(params.reads).transpose().set {fastqc_ch}
    Channel.fromFilePairs(params.reads).set {align_ch}

    PARSE_GTF(params.gtf)
    FASTQC(fastqc_ch)

    INDEX(params.genome, params.gtf)
    ALIGN(align_ch, INDEX.out)
    
    multiqc_ch = FASTQC.out.zip
        .mix(ALIGN.out.log)
        .collect()
    
    MULTIQC(multiqc_ch)

    VERSE(ALIGN.out.bam, params.gtf)

    CONCAT(VERSE.out.counts.collect())


}