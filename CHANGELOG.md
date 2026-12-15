# oist/plessy_nf_GenomicBreaks: Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [v1.0.0.2](https://github.com/oist/plessy_nf_GenomicBreaks/releases/tag/1.0.0.2) - [unreleased]

- New output `<prefix>.svs.tsv.gz`: all the structural variants of
  `iterateSVs()` (`Inv`, `Tra`, `Unx`), one row per variant, with pattern
  name, scale, iteration, ranges and breakpoint regions (`<seq>:<start>-<end>`
  lists, 0-based half-open).  Text columns stay out of the YAML file.
- New statistics `inversion_pairs_nested_target`,
  `inversion_pairs_crossing_target` and `inversion_pairs_adjacent_target`:
  pairs of inversions by the relation of their inverted segments, read from
  the coordinates rather than from the pattern names (nested inversions have
  no pattern name; two inversions are twins only when no alignment lies
  between them).

## [v1.0.0.1](https://github.com/oist/plessy_nf_GenomicBreaks/releases/tag/1.0.0.1) "Daruma" - [December 15th 2026]

- New `--genomicbreaks_container` parameter, to replace the container image, for instance to test a new one before its release.
- Use GenomicBreaks [1.0.0](https://github.com/oist/GenomicBreaks/releases/tag/1.0.0) and update the skeleton accordingly.
- Load the nf-schema plugin so suppress starting errors.
- A failed task is no longer ignored after two retries.
- The skeleton is now in `assets/skeleton.Rmd`. The `./skeleton.Rmd` file stays for backwards compatibility.
- Small fixes for `nf-core lint` to pass.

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
