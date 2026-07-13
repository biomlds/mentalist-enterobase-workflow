# Workflow Manifest

## Name
mentalist-enterobase-workflow

## Version
1.0.0

## Creation date
2026-07-13

## Description
Container-based workflow wrapping the Mentalist Enterobase pipeline with a preprocessing step that expands missing `*.medaka.fasta.gz` files before container execution.

## Module inventory
- `UNZIP_MEDAKA_FASTA`
- `RUN_CONTAINER`
- `RUN_PIPELINE` subworkflow

## File inventory
- `main.nf`
- `nextflow.config`
- `nextflow_schema.json`
- `output_definition.json`
- `README.md`
- `MANIFEST.md`
- `modules/unzip_medaka/main.nf`
- `modules/run_container/main.nf`
- `subworkflows/run_pipeline.nf`
- `test/test.config`
- `test_data/README.md`

## Container dependencies
- Local Podman image: `mentalist:ONT-1.0.0-withEnterobase`

## External tools
- `podman`
- `gunzip`
- `bash`
- `Nextflow`

## Reference databases
- None specified by the user

## Validation status
WARNING

## Example execution commands
```bash
nextflow run main.nf     --input_folder /mnt/scratch/projects/20200612_Mentalist_analysis/FASTQ-links/Run19_20260623_YH     --output_folder /mnt/scratch/projects/20250502_Genome_similarity/analysis     --project_name Run19_20260623_YH-withEnterobase2
```
