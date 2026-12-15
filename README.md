# Pairwise Genome Comparison Statistics

The version number is the one of the _GenomicBreaks_ package in the
`genomicbreaks` modules's Singularity image, plus 1 per changes in the
`assets/skeleton.Rmd` file.

## Mandatory parameters

 * `--input`: path to a sample sheet in tab-separated format with one header
   line `id	file`, and one row per genome (ID and path to FASTA file).

## Optional parameters

 * `--skel`: path or URL to a "skeletton" Rmarkdown file (default:
   `assets/skeleton.Rmd` of the revision that runs).  Releases up to 0.24.0.2
   download `skeleton.Rmd` from the main branch instead; that file is kept
   unchanged at the root of the repository for them.
 * `--trace_report_suffix`: suffix of the files in `pipeline_info/` (default:
   launch time, `yyyy-MM-dd_HH-mm-ss`).
 * `--genomicbreaks_container`: container image of the statistics process,
   replacing the one set in `modules/local/genomicbreaks/main.nf` (path to a
   Singularity image file, URL, or image name in a registry).

## Execution reports

As in nf-core pipelines, each run writes in `<outdir>/pipeline_info/` an
execution report, a timeline, a trace, a DAG and the parameters of the run,
all suffixed with `--trace_report_suffix`, so that resumed or repeated runs
add files instead of overwriting them.  The trace has Nextflow's default
fields first, followed by requested resources, attempt, I/O counters and CPU model.

## Run

See the [`makeGBreaksInputFile.sh`](https://github.com/oist/LuscombeU_ScramblingInTheTreeOfLife/blob/main/scripts/makeGBreaksInputFile.sh)
script in `oist/LuscombeU_ScramblingInTheTreeOfLife` for  an example on how
to construct an input file.  Then, run the pipeline.  If needed, do not forget
to give a path to a work directory writable by the compute node (at OIST, it
is on the `/flash` file system) using the `-w` option.

    nextflow run oist/plessy_nf_GenomicBreaks -r main -profile oist --input your_input_file.tsv
 
## Test

The `test` profile runs the pipeline on the small alignment between a
SARS-CoV-2 genome and a SARS-CoV-2 contig assembly in `test_data/`, from any
launch directory.

    nextflow run oist/plessy_nf_GenomicBreaks -r main -profile oist,test

## Outputs

In `<outdir>/genomicbreaks/`, for each alignment `<id>` of the sample sheet:

 * `<id>.yaml`: statistics, numbers only (some readers of the YAML files
   convert whole columns to text when one value is text).
 * `<id>.html`: the rendered report, with the definitions of the statistics
   and of the columns of the next file.
 * `<id>.svs.tsv.gz`: all structural variants found by `iterateSVs()`
   (inversions `Inv`, transpositions `Tra`, alignments dropped as
   unexplained `Unx`), one row per variant: type, pattern name, scale and
   iteration, range on each genome, and breakpoint regions as
   `<seq>:<start>-<end>` lists separated by `;`, in 0-based half-open
   coordinates (as in BED).  When a genome has more than 250 sequences, only
   the 250 longest (in aligned bases) are analysed, for the statistics and
   for this file.

## nf-test

As in the nf-core template, `tests/default.nf.test` runs the `test` profile
and `modules/local/genomicbreaks/tests/main.nf.test` runs the process alone,
each in real and in `-stub` mode, and compares the outputs with the snapshots
in the `.snap` files.  The rendered HTML report is checked by name only; the
YAML statistics are checked by content.  The real mode needs the Singularity
image, for instance with the `oist` profile:

    nf-test test --profile +oist                    # all tests
    nf-test test tests/default.nf.test --profile +oist
    nf-test test --profile +oist --update-snapshot  # after an intended change of the outputs

The stub tests need no container.

## Test locally

    nextflow run . -profile oist,test # don't forget -w if the compute nodes can not write to the current directory.

## Test a new image

Give the image with `--genomicbreaks_container`, for instance:

    nextflow run . -profile oist,test --genomicbreaks_container /path/to/GenomicBreaks_x.y.z.sif

Prefer an absolute path: Nextflow resolves a relative one against the launch
directory, and takes it for the name of an image on Docker Hub when no such
file exists there.  A local image file is used in place, not copied to the
cache, so it must be readable from the compute nodes.  The value is recorded
in `<outdir>/pipeline_info/params_*.json`.

## Tip

Cache the singularity image to avoid multiple downloads, using the
`singularity.cacheDir` option in `~/.nextflow/config`.
