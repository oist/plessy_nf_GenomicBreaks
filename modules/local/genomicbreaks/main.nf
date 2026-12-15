process GENOMICBREAKS_STATS {
    tag "$meta.id"
    label 'process_low'

    // conda "${moduleDir}/environment.yml"
    // params.genomicbreaks_container replaces the image, for instance to test a
    // new one before its release.  It is read here, when the tasks are created,
    // so that a value set in any configuration file is taken into account.
    container "${ params.genomicbreaks_container ?: (
        workflow.containerEngine in ['singularity', 'apptainer'] && !task.ext.singularity_pull_docker_container ?
        'https://github.com/oist/GenomicBreaks/releases/download/1.0.0/GenomicBreaks_1.0.0.sif':
        'quay.io/biocontainers/YOUR-TOOL-HERE' ) }"

    input:
    tuple val(meta), path(maf)
    path(skel)

    output:
    tuple val(meta), path("*.yaml"), emit: yaml
    tuple val(meta), path("*.svs.tsv.gz"), emit: svs
    path "*.html"                  , emit: html
    tuple val("${task.process}"), val('genomicbreaks'), eval("printf TBD"), topic: versions, emit: versions_genomicbreaks
    // Rscript -e 'cat(packageDescription("GenomicBreaks")\$Version)' > ${software}.version.txt

    when:
    task.ext.when == null || task.ext.when

    script:
    def args = task.ext.args ?: ''
    def prefix = task.ext.prefix ?: "${meta.id}"
    """
    cp ${skel} not-a-symbolic-link.Rmd
    R -e 'rmarkdown::render(
        "not-a-symbolic-link.Rmd",
        output_file = "./${prefix}.html",
        params = list(alnFile = "${maf}", prefix = "${prefix}"))'
    """

    stub:
    def args = task.ext.args ?: ''
    def prefix = task.ext.prefix ?: "${meta.id}"
    """
    echo $args
    
    touch ${prefix}.html ${prefix}.yaml
    echo "" | gzip > ${prefix}.svs.tsv.gz
    """
}
