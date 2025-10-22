#!/usr/bin/env nextflow

process ALIGN {
    label 'process_high'
    container 'ghcr.io/bf528/star:latest'
    publishDir params.outdir, mode: "copy"

    input:
    tuple val(sample_id), path(reads)
    path index

    output:
    tuple val(sample_id), path("*.bam"), emit: bam
    path("*.Log.final.out"), emit: log

    // originally included tuple val(sample_id) to each output and ${sample_id} in place of *

    shell:
    """
    mkdir star_map
    
    STAR --runThreadN $task.cpus \
        --genomeDir $index \
        --readFilesIn ${reads[0]} ${reads[1]} \
        --readFilesCommand zcat \
        --outFileNamePrefix ${sample_id}. \
        --outSAMtype BAM SortedByCoordinate \
        2> ${sample_id}.Log.final.out
    """

    stub:
    """
    touch ${sample_id}.Aligned.out.bam
    touch ${sample_id}.Log.final.out
    """

}