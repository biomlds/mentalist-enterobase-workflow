nextflow.enable.dsl=2

workflow {

    take:
    input_folder
    output_folder
    project_name

    main:
    RUN_PIPELINE(
        input_folder,
        output_folder,
        project_name
    )

    emit:
    RUN_PIPELINE.out
}
