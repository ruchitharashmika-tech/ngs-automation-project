process FASTQC {
    container 'biocontainers/fastqc:v0.11.9_cv8'

    input:
    tuple file(read1), file(read2)

    output:
    file "*_fastqc.html"

    script:
    """
    fastqc $read1 $read2
    """
}


process TRIMMOMATIC {
    container 'quay.io/biocontainers/trimmomatic:0.39--1'

    input:
    tuple file(read1), file(read2)

    output:
    tuple file("forward_paired.fastq"), file("reverse_paired.fastq")

    script:
    """
    trimmomatic PE \
    $read1 $read2 \
    forward_paired.fastq forward_unpaired.fastq \
    reverse_paired.fastq reverse_unpaired.fastq \
    SLIDINGWINDOW:4:20 MINLEN:36
    """
}

workflow {

    reads = Channel.of(
        tuple(
            file("SRR36147019_1.fastq"),
            file("SRR36147019_2.fastq")
        )
    )

    FASTQC(reads)
    TRIMMOMATIC(reads)
}
