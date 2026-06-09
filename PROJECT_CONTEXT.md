# Project Context

## Purpose

`InOutDiags` is a LaTeX/TikZ package for diagrammatic contributions in
Keldysh input-output theory. It draws vertices, retarded/advanced/Keldysh
propagators, classical-classical loops, and input/output operators.

The package originated as research code and was prepared for public release on
June 9, 2026. Backward compatibility with the original documented commands is
the primary constraint.

The package was renamed from `KeldyshInOutDiags` to `InOutDiags` in version
0.2.0. `KeldyshInOutDiags.sty` is retained only as a compatibility wrapper.

## Public API

The original command names and argument forms are preserved:

- `\vertexcoordinates{vertex}`
- `\Gret[scale]{start}{end}`
- `\Gretup[scale]{start}{end}`
- `\Gretdown[scale]{start}{end}`
- `\Gadv[scale]{start}{end}`
- `\Gadvup[scale]{start}{end}`
- `\Gadvdown[scale]{start}{end}`
- `\Gkel[scale]{start}{end}`
- `\Gkelup[scale]{start}{end}`
- `\Gkeldown[scale]{start}{end}`
- `\clloop[scale]{vertex}{angle}`
- `\createinput[scale]{leg}{vertex}`
- `\destroyinput[scale]{leg}{vertex}`
- `\createoutput[scale]{leg}{vertex}`
- `\destroyoutput[scale]{leg}{vertex}`
- `\createoutputK[scale]{leg}{vertex}`
- `\destroyoutputK[scale]{leg}{vertex}`

The compatibility aliases `\gettikzxy`, `\xd`, and `\yd` are retained because
they existed globally in the original package, although they are not part of
the recommended API.

## Configuration API

New documents may use:

- `\inoutset{key=value,...}` for package geometry;
- the `in-out diagram=<scale>` TikZ style for complete-diagram scaling;
- `in-out diagrams/line` and `in-out diagrams/vertex` TikZ styles for appearance.

Configuration keys include attachment distance, vertex radius, arc height,
loop radius, input marker half width, and output marker radius.

The former `\keldyshset`, `keldysh diagram`, and `keldysh in-out/...` names are
compatibility aliases and should not be used in new documents.

## Repository Structure

```text
.
├── InOutDiags.sty
├── KeldyshInOutDiags.sty
├── main.tex
├── README.md
├── CHANGELOG.md
├── CITATION.cff
├── CONTRIBUTING.md
├── LICENSE
├── Makefile
├── doc/
│   ├── manual.tex
│   ├── manual-content.tex
│   └── references.bib
├── examples/
│   ├── minimal.tex
│   ├── input-output.tex
│   └── scaling.tex
├── testfiles/
│   ├── legacy-api.tex
│   ├── legacy-package-name.tex
│   ├── engine-smoke.tex
│   ├── name-collisions.tex
│   ├── propagators.tex
│   └── operator-orientations.tex
└── .github/
    ├── workflows/latex.yml
    └── ISSUE_TEMPLATE/
```

`main.tex` remains the root manual entry point. `doc/manual-content.tex`
contains the thesis-includable body and deliberately has no document class,
document environment, title page, or bibliography command.

## Dependencies

The package directly requires only:

- LaTeX2e;
- TikZ/PGF;
- TikZ libraries `arrows.meta`, `calc`, and `decorations.markings`.

The unused `decorations.pathmorphing` and `ifthen` dependencies from the
original implementation were removed.

## Implementation Notes

- Repeated straight and curved propagator logic is implemented through private
  `\KIO@...` helpers.
- Repeated output marker geometry is centralized.
- Internal dimensions and coordinate calculations are grouped and prefixed.
- Public commands no longer create generic TikZ coordinates such as `start`,
  `end`, `mid`, `midd`, or `quart`.
- Existing line weights, attachment geometry, dash patterns, arrow directions,
  and endpoint markers are preserved by default.
- Package metadata reports version 0.2.0 dated June 9, 2026.
- `KeldyshInOutDiags.sty` contains no drawing implementation; it loads
  `InOutDiags.sty` and reports a deprecation warning.

## Verification

The repository contains:

- one fixture covering every original public command;
- all eight orientations for every input/output operator;
- both coordinate orders for curved propagators;
- legacy optional scaling;
- a collision test for generic coordinate names;
- builds for pdfLaTeX, LuaLaTeX, and XeLaTeX in GitHub Actions.

During the refactor:

- all 10 pages of the legacy API fixture retained the same page geometry;
- the first-page legacy raster was byte-identical;
- dedicated propagator and operator renders were visually compared;
- 147 stray missing-character warnings were eliminated.

## Release Metadata

- License: LPPL 1.3c or later
- Maintenance status: author-maintained
- Current maintainer: Aaron Daniel
- Repository:
  `https://github.com/aarondanielphysics/Input-Output-Diagrams-`
- Initial public version: 0.2.0

## Remaining External Actions

The source tree is ready for a release, but publishing is intentionally
separate from code preparation:

- review and commit the changes;
- push the branch;
- create and push tag `v0.2.0`;
- create the GitHub release and attach `build/main.pdf`;
- optionally prepare and submit a CTAN archive.

Those actions change remote repository state and should occur only after the
maintainer reviews the generated manual and release contents.
