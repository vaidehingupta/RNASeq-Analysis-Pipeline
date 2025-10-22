#!/usr/bin/env nextflow

process FASTQC {
    label 'process_low'
    container 'ghcr.io/bf528/fastqc:latest'
    publishDir params.outdir, mode: 'copy'

    input:
    tuple val(sample_id), path(fastq)

    output:
    path("*.html"), emit: html
    path("*.zip"), emit: zip

    // originally included tuple val(sample_id) to each output

    shell:
    """
    fastqc $fastq
    """

    stub:
    """
    touch ${sample_id}_fastqc.html
    touch ${sample_id}_fastqc.zip
    """

}