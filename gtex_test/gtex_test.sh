#! /bin/bash
set -euo pipefail
nextflow run ../main.nf \
    -c ../conf/gcloud.config \
    --outdir 'gs://test-bucket-eli/nextflow/full_test_run_aps' \
    --gtf gs://refs-for-gtex/extended_annotations.gtf \
    --genome_fasta gs://refs-for-gtex/GRCh38.primary_assembly.genome.fa \
    --input samplesheet.csv \
    -with-trace \
    -with-report
