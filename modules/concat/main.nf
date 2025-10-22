#!/usr/bin/env nextflow

process CONCAT {
    container 'ghcr.io/bf528/pandas:latest'
    publishDir params.outdir, mode: 'copy'

    input:
    path(counts)

    output:
    path 'verse_concat.csv', emit: concat

    shell:
    """
    concat_counts.py -i ${counts.join(' ')} -o verse_concat.csv
    """

    stub:
    """
    touch verse_concat.csv
    """

}