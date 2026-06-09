# Cleanup and Publication Roadmap

This roadmap turns the current research repository into a small, maintainable
LaTeX package with a thesis-compatible manual and a reproducible public release.

## 1. Establish a Reproducible Baseline

- Add a minimal example that imports `KeldyshInOutDiags.sty`, not `copy.sty`.
- Capture representative output for every public command and orientation.
- Add tests for horizontal, vertical, and diagonal operator legs.
- Confirm behavior with pdfLaTeX and LuaLaTeX; add XeLaTeX if needed.
- Record existing visual behavior before refactoring.

**Completion criterion:** one command builds all examples and all current
public commands have regression coverage.

## 2. Separate Core Package From Research Files

- Make `KeldyshInOutDiags.sty` the only package implementation.
- Remove `copy.sty` after confirming that its only intentional difference is
  the older line weight.
- Move reusable figures from `fig1.tex` into `examples/`.
- Remove or archive the incomplete `notes.tex`.
- Remove `jlcode.sty`; it is unrelated third-party code and is not needed by
  the package or manual.
- Replace `preamble.sty` with a minimal manual preamble.
- Reduce `bib.bib` to references cited by the manual.

**Completion criterion:** every tracked file has a clear package,
documentation, example, test, or repository-maintenance purpose.

## 3. Refactor the Package Internals

- Add `\NeedsTeXFormat{LaTeX2e}` and versioned `\ProvidesPackage` metadata.
- Prefix or locally scope all internal macros, lengths, and TikZ coordinates.
- Remove unused TikZ libraries and variables.
- Replace repeated propagator code with one internal path-drawing helper.
- Replace the four repeated output-marker blocks with one orientation-aware
  marker helper.
- Normalize all dimension comparisons and remove stray semicolons.
- Define TikZ styles or keys for line width, dashes, arrows, vertex size,
  marker size, arc height, loop radius, and scale.
- Keep the current public commands as compatibility wrappers.
- Add useful package errors for missing or coincident coordinates where
  practical.

**Completion criterion:** the implementation is substantially shorter, has no
generic global helper names, and produces unchanged approved reference output.

## 4. Redesign Scaling and Configuration

- Decide whether scaling should use a package key, TikZ `scale`, or
  `transform shape`.
- Make all dimensions respond consistently to the chosen mechanism.
- Preserve the existing optional numeric argument during a compatibility
  period.
- Document defaults and show how users can override styles globally or per
  diagram.

**Completion criterion:** users can resize a complete diagram through one
documented interface without coordinating multiple manual scale settings.

## 5. Rewrite `main.tex` as the Manual

- Move the thesis-compatible body to `doc/manual-content.tex`.
- Make `doc/manual.tex` a minimal standalone wrapper.
- Start with installation and a complete minimal example.
- Explain the diagram notation before listing commands.
- Present vertices, propagators, loops, inputs, and outputs in API tables.
- Give each command one concise source example and one rendered result.
- Replace repeated large orientation grids with compact reference figures.
- Add a styling/scaling section and two complete research examples.
- Add troubleshooting, compatibility, and version information.
- Use unique labels and remove custom commands imported only from the thesis.
- Keep only references actually cited in the manual.

**Completion criterion:** the manual builds independently and
`manual-content.tex` can be included in the thesis without importing a second
document class or a personal preamble.

## 6. Add Build and Quality Tooling

- Add `.gitignore` entries for LaTeX build products.
- Add `latexmkrc` or a small `Makefile` with `manual`, `examples`, `test`, and
  `clean` targets.
- Adopt `l3build` if visual/API regression needs justify it.
- Run `chktex` or an equivalent linter with a project-specific configuration.
- Add GitHub Actions to build the manual and examples on pushes and pull
  requests.
- Upload the manual PDF as a CI artifact.

**Completion criterion:** a clean clone can be validated by one documented
command and the same command runs in CI.

## 7. Prepare Public Repository Metadata

- Choose and add a license. LPPL 1.3c is the conventional starting point for a
  LaTeX package.
- Add `CHANGELOG.md` and select an initial semantic version.
- Add `CITATION.cff` with author, title, version, repository URL, and related
  thesis/publication metadata.
- Add issue templates for bugs and feature requests.
- Add contribution guidance after the supported API and test command are
  stable.
- Add manual/example images to the README only after they can be generated
  reproducibly.

**Completion criterion:** visitors can understand what the project does, how
  to install and cite it, what license applies, and how to report a problem.

## 8. Create the First Public Release

- Build from a clean checkout.
- Verify all examples and supported LaTeX engines.
- Review the package API for accidental public internals.
- Tag the initial release and attach the manual PDF.
- Create a GitHub release with installation notes and known limitations.
- Consider a CTAN-compatible archive only after the GitHub release is stable.

**Completion criterion:** the tagged source, manual, examples, citation
metadata, and license agree on the package name and version.

## Recommended Order of Work

1. Add baseline examples and tests.
2. Remove unrelated and duplicate files.
3. Refactor internals while preserving output.
4. Simplify scaling and styling.
5. Rewrite and verify the manual.
6. Add CI, license, citation, and release metadata.
7. Publish the first tagged GitHub release.

