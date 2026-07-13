# Mentalist Enterobase Workflow

## Description
This workflow runs a containerized Mentalist Enterobase pipeline on a directory of FASTQ files.

## Inputs

| Parameter | Description |
|----------|------------|
| input_folder | Folder containing FASTQ files |
| output_folder | Output folder |
| project_name | Project name |

## Usage

```bash
nextflow run main.nf     --input_folder /path/to/fastq     --output_folder /path/to/output     --project_name my_run
```

## Requirements
- Podman installed
- Local container image already built and available on the execution machine:
  `mentalist:ONT-1.0.0-withEnterobase`

## Preprocessing Step

The workflow automatically checks for:

`*.medaka.fasta.gz`

If the corresponding:

`*.medaka.fasta`

is missing, the file will be uncompressed before analysis.

Existing uncompressed files are not overwritten.

## Output
Results will be stored in:

```text
output_folder/project_name/
```
