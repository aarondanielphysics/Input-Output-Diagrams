# Changelog

All notable changes to this project will be documented here.

## [Unreleased]

### Added

- Canonical `InOutDiags` package name and configuration namespace.
- Compatibility wrapper and aliases for the former `KeldyshInOutDiags` name.
- Standalone and thesis-includable package manual.
- Minimal, input-output, and scaling examples.
- Compatibility and visual regression fixtures for every public command.
- Package configuration keys and the `in-out diagram` scaling style.
- Build, lint, and GitHub Actions configuration.
- LPPL 1.3c licensing and citation metadata.

### Changed

- Renamed the package from `KeldyshInOutDiags` to `InOutDiags`.
- Refactored repeated propagator and operator geometry into private helpers.
- Scoped package internals to avoid overwriting common TikZ coordinate names.
- Reduced the package implementation while preserving the original public API.
- Made `main.tex` a lightweight entry point for the new manual.

### Removed

- Duplicate `copy.sty` implementation.
- Research-specific preamble, scratch fragment, and bibliography.
- Vendored `jlcode.sty`, which was unrelated to diagram rendering.

### Fixed

- Removed stray semicolons and invalid dimension comparisons that generated
  missing-character warnings.
- Removed duplicate manual labels and the unrelated font dependency that
  prevented the old manual from compiling.

[Unreleased]: https://github.com/aarondanielphysics/Input-Output-Diagrams-/compare/v0.2.0...HEAD
