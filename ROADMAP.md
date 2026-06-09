# Cleanup and Publication Roadmap

## Completed

- [x] Added canonical examples using `KeldyshInOutDiags.sty`.
- [x] Added compatibility coverage for every public command.
- [x] Added all horizontal, vertical, and diagonal operator orientations.
- [x] Added pdfLaTeX, LuaLaTeX, and XeLaTeX CI builds.
- [x] Recorded and visually compared legacy rendering behavior.
- [x] Made `KeldyshInOutDiags.sty` the only package implementation.
- [x] Removed `copy.sty`, `jlcode.sty`, the research preamble, scratch notes,
      and the oversized research bibliography.
- [x] Added package metadata and LPPL licensing notices.
- [x] Prefixed and scoped package internals.
- [x] Consolidated repeated propagator and output-marker code.
- [x] Removed unused dependencies, stray characters, and fragile comparisons.
- [x] Preserved all original public commands and optional arguments.
- [x] Added package geometry keys and a complete-diagram scaling style.
- [x] Replaced `main.tex` with a standalone, thesis-compatible manual system.
- [x] Added installation, notation, API, scaling, examples, compatibility, and
      troubleshooting documentation.
- [x] Added a Makefile, `.gitignore`, ChkTeX configuration, and GitHub Actions.
- [x] Added a changelog, citation metadata, contribution guide, and issue forms.

## Maintainer Review

- [ ] Review `build/main.pdf` for thesis wording and visual preferences.
- [ ] Confirm that version `0.1.0` is the desired first public version.
- [ ] Confirm the LPPL 1.3c-or-later license choice.
- [ ] Decide whether examples derived from ongoing research need additional
      scientific context or attribution.

## External Release Actions

- [ ] Commit the prepared source tree.
- [ ] Push the branch and allow GitHub Actions to complete.
- [ ] Create and push tag `v0.1.0`.
- [ ] Create a GitHub release and attach the generated manual PDF.
- [ ] Optionally prepare a CTAN-compatible archive after the GitHub release is
      stable.

These final actions modify remote state or publish the package and are kept
separate from compatibility-preserving source cleanup.
