# oist/plessy_nf_GenomicBreaks: Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

- GenomicBreaks [1.0.0](https://github.com/oist/GenomicBreaks/releases/tag/1.0.0).
- `--genomicbreaks_container` parameter, to replace the container image, for instance to test a new one before its release.
- Load the nf-schema plugin, so that Nextflow recognises the `validation` options that institutional profiles such as `-profile oist` set, instead of warning about them.  Nextflow 25.10 or later is required.
- A failed task is no longer ignored after two retries: the run stops, once the running tasks have finished, and reports the error of the failed task.  As in nf-core pipelines, a task killed with an exit status that signals a lack of resources (130–145, 104, 175–177) is retried once, with twice the memory and time.
- The skeleton is `assets/skeleton.Rmd` of the revision that runs, instead of `skeleton.Rmd` of the main branch on GitHub, so that a change of the skeleton no longer reaches other releases.  `skeleton.Rmd` stays unchanged at the root for the releases up to 0.24.0.2, which download it from the main branch.
- The skeleton follows GenomicBreaks 1.0.0, which removed `flagAll()`: structural variants are found with `iterateSVs()`.  `inverted_width_target` and `translocated_width_target` are now the widths of the inversions and of the moved ranges, instead of those of the ranges at their left, which `flagAll()` flagged.  `double_inv_width_target` and `twin_inv_width_target` are removed: the inversions of these patterns are counted as inversions.  The new `inversion_breakpoints_in_inversions_target` counts the breakpoint regions of inversions that lie within another inversion.  The skeleton needs GenomicBreaks 1.0.0 or later.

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
