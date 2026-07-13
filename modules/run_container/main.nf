process RUN_CONTAINER {

    tag "${project_name}"

    input:
    val input_folder
    val output_folder
    val project_name

    output:
    path "${output_folder}/${project_name}", emit: out, optional: true

    script:
    """
    echo "Running Mentalist Enterobase container"

    mkdir -p ${output_folder}

    podman run --rm         --userns=keep-id         --user $(id -u):$(id -g)         -v ${input_folder}:/data/input:ro         -v ${output_folder}:/data/output:rw         mentalist:ONT-1.0.0-withEnterobase ${project_name}

    echo "Container execution complete"
    """
}
