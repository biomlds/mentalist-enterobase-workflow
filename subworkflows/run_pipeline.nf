nextflow.enable.dsl=2

include { UNZIP_MEDAKA_FASTA } from '../modules/unzip_medaka/main.nf'
include { RUN_CONTAINER } from '../modules/run_container/main.nf'

workflow RUN_PIPELINE {

    take:
    input_folder
    output_folder
    project_name

    main:

    PREPARED_INPUT = UNZIP_MEDAKA_FASTA(input_folder)

    RUN_CONTAINER(
        PREPARED_INPUT.out,
        output_folder,
        project_name
    )

    emit:
    RUN_CONTAINER.out
}
