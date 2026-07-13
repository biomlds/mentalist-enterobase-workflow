process UNZIP_MEDAKA_FASTA {

    tag "prepare_medaka_fastas"

    cpus 1
    memory '1 GB'

    input:
    val input_folder

    output:
    val input_folder, emit: out

    script:
    """
    echo "Checking for compressed medaka FASTA files in: ${input_folder}"

    shopt -s nullglob

    for gz_file in ${input_folder}/*.medaka.fasta.gz; do
        fasta_file=${gz_file%.gz}

        if [[ -f "$fasta_file" ]]; then
            echo "Skipping: $(basename $gz_file) (already uncompressed)"
        else
            echo "Uncompressing: $(basename $gz_file)"
            gunzip -c "$gz_file" > "$fasta_file"
        fi
    done

    echo "Medaka FASTA check complete"
    """
}
