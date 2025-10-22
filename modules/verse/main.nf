#!/usr/bin/env nextflow

process VERSE {
    label "process_single"
    container "ghcr.io/bf528/verse:latest"
    publishDir params.outdir, mode: 'copy'

    input: 
    tuple val(sample_id), path(bam)
    path(gtf)

    output:
    path("*.exon.txt"), emit: counts

    shell:
    """
    verse -S -a ${gtf} -o ${sample_id} $bam
    """
    
    stub:
    """
    touch ${sample_id}.exon.txt
    """
    

}