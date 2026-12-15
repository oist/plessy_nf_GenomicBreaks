# oist/plessy_nf_GenomicBreaks: Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

- The manifest name is `oist/plessy_nf_GenomicBreaks`, in the `<prefix>/<name>` form that nf-core/tools expects: `nf-core pipelines lint` stopped with "not enough values to unpack (expected 2, got 1)" on `pairwiseGenomeAlignStats`.
- New `.nf-core.yml` and `modules.json`, so that `nf-core pipelines lint` runs to the end: `.nf-core.yml` declares the repository type and turns off the four lint tests that need a `nextflow_schema.json`, which this pipeline does not have.

## [v1.0.0.1](https://github.com/oist/plessy_nf_GenomicBreaks/releases/tag/1.0.0.1) "Daruma" - [December 15th 2026]

- New `--genomicbreaks_container` parameter, to replace the container image, for instance to test a new one before its release.
- Use GenomicBreaks [1.0.0](https://github.com/oist/GenomicBreaks/releases/tag/1.0.0) and update the skeleton accordingly.
- Load the nf-schema plugin so suppress starting errors.
- A failed task is no longer ignored after two retries.
- The skeleton is now in `assets/skeleton.Rmd`. The `./skeleton.Rmd` file stays for backwards compatibility.

## [v0.24.0.2](https://github.com/oist/plessy_nf_GenomicBreaks/releases/tag/0.24.0.2) "kāfēiguǎn" - [October 30th 2026]

- Execution reports as in nf-core pipelines.
- nf-test tests as in the nf-core template.

## [v0.24.0.1](https://github.com/oist/plessy_nf_GenomicBreaks/releases/tag/0.24.0.1) "Pause café" - [September 2nd 2026]

- GenomicBreaks [0.24.0](https://github.com/oist/GenomicBreaks/releases/tag/0.24.0).
- Compatibiltiy with 2026 Nextflow versions.
- Fix documentation on how to run tests.

## [v0.23.0.5](https://github.com/oist/plessy_nf_GenomicBreaks/releases/tag/0.23.0.5) "Isogashisugi" - [August 12th 2026]

- Fix the code that keeps only the longest 250 sequences.

## [v0.23.0.4](https://github.com/oist/plessy_nf_GenomicBreaks/releases/tag/0.23.0.4) "Hidokunai?" - [August 11th 2026]

- Keep only the longest 250 sequences, because some genomes that I use in a benchmark and that did not go through the stl_preprocess pipeline have more than one million contigs.

## [v0.23.0.3](https://github.com/oist/plessy_nf_GenomicBreaks/releases/tag/0.23.0.3) "Geki Kantan" - [July 30th 2026]

- Stop issuing pipeline version in the YAML output as it caused numeric to string conversions in the downstream pipeline.

## [v0.23.0.2](https://github.com/oist/plessy_nf_GenomicBreaks/releases/tag/0.23.0.2) "Motto Kantan" - [July 29th 2026]

- Further adjustments to nf-core/pairgenomealign version 3.

## [v0.23.0.1](https://github.com/oist/plessy_nf_GenomicBreaks/releases/tag/0.23.0.1) "Kantan" - [July 29th 2026]

- Move singularity image from Dropbox to GitHub.
- Load aligments in _blasttab+_ format.
