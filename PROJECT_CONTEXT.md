# Project Context

## Purpose

`KeldyshInOutDiags` is a LaTeX/TikZ package for drawing diagrammatic
representations used in Keldysh input-output theory. It provides commands for:

- defining a vertex and eight surrounding attachment coordinates;
- drawing retarded, advanced, and Keldysh propagators;
- drawing equal-time classical-classical loops;
- attaching input creation and annihilation operators;
- attaching output creation and annihilation operators.

The immediate project goals are to simplify the implementation, turn
`main.tex` into a thesis-quality and standalone package manual, and prepare the
repository for public release on GitHub.

## Current Repository

| File | Role | Assessment |
| --- | --- | --- |
| `KeldyshInOutDiags.sty` | Main package implementation | Core project; 720 lines with substantial repeated drawing logic |
| `main.tex` | Draft manual | Covers the public commands, but is repetitive and coupled to a thesis-specific preamble |
| `preamble.sty` | General research/thesis preamble | Far broader than the manual needs; loads many unrelated packages |
| `copy.sty` | Older package copy | Near-duplicate of the main package; differs mainly by line thickness |
| `fig1.tex` | Standalone research figure | Uses `copy.sty`, not the canonical package |
| `notes.tex` | Scratch fragment | Incomplete LaTeX code; not a compilable document |
| `bib.bib` | Research bibliography | Contains many entries unrelated to the package manual |
| `jlcode.sty` | Vendored Julia listings package | Third-party code, version 6.1.2; unrelated to diagram rendering |

There is currently no README, license, changelog, release metadata, automated
test suite, CI configuration, or build configuration.

## Public Command Surface

All package commands currently accept TikZ coordinate names. Most drawing
commands also accept an optional numeric scale as their first argument.

### Vertices

- `\vertexcoordinates{vertex}`

This draws the vertex and defines `T`, `TR`, `R`, `BR`, `B`, `BL`, `L`, and
`TL` coordinates by appending those suffixes to the supplied coordinate name.
For example, `\vertexcoordinates{V}` creates `VT`, `VTR`, and so on.

### Propagators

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

### Input and Output Operators

- `\createinput[scale]{leg}{vertex}`
- `\destroyinput[scale]{leg}{vertex}`
- `\createoutput[scale]{leg}{vertex}`
- `\destroyoutput[scale]{leg}{vertex}`
- `\createoutputK[scale]{leg}{vertex}`
- `\destroyoutputK[scale]{leg}{vertex}`

## Dependencies

The package itself directly requires:

- LaTeX2e;
- TikZ/PGF;
- `ifthen`;
- TikZ libraries `arrows.meta`, `calc`, `decorations.markings`, and
  `decorations.pathmorphing`.

`decorations.pathmorphing` appears unused and should be verified before removal.

The draft manual indirectly requires many additional packages through
`preamble.sty`. Most are unrelated to the manual. In particular, the manual
loads the vendored `jlcode.sty` despite containing no Julia code.

## Baseline Build Status

Checks performed on June 9, 2026:

- `fig1.tex` compiles with `pdflatex` and produces a one-page PDF.
- Its log contains repeated missing-character warnings caused by stray
  semicolons in the package macros.
- `main.tex` does not compile in the current environment. It fails while
  loading `jlcode.sty`, which requests an unavailable Courier font metric.
- `main.tex` has duplicate figure labels, including repeated
  `fig:Gret_versions` and `fig:vertex_coordinates`.
- The geometry configuration is over-specified.
- The package has no `\NeedsTeXFormat` or `\ProvidesPackage` declaration.

## Main Technical Issues

### Repeated Implementation

The propagator commands repeat the same setup, midpoint, curvature, dash, and
arrow logic. The four output-operator commands repeat roughly 100 lines each,
with only line style, arrow direction, and endpoint fill changing.

The output marker code also calculates both `\radiuss` and `\radiusss` from the
same expression.

### Global Names and Collision Risk

The package creates generic TikZ coordinates such as `start`, `end`, `mid`,
`midd`, and `quart`. It also defines generic lengths and helper commands such as
`\xd`, `\yd`, and `\gettikzxy`. These may overwrite names used by a document or
another package.

Internal names should be package-prefixed or scoped inside a TikZ group.

### Fragile Geometry Tests

Direction is determined by extracting coordinate dimensions and comparing
lengths with nested `ifthen` expressions. Several comparisons use inconsistent
forms, for example `\ifthenelse{\xd = 0}` versus
`\ifthenelse{\lengthtest{\xd < 0pt}}`.

The implementation should use one tested direction helper or native TikZ/PGF
geometry mechanisms.

### Styling and Scaling

Dimensions such as vertex radius, attachment offset, loop radius, marker size,
arrow length, and arc height are hard-coded. The optional scale argument only
adjusts selected visual properties, so users must also manually change the
TikZ coordinate vectors.

A TikZ key family would provide clearer and more consistent configuration.

### Documentation Coupling

The manual imports a broad personal preamble, duplicates source and rendered
examples by hand, and relies on custom thesis math commands in its final
example. This makes it difficult to build independently or include cleanly in a
thesis.

The manual should have a minimal preamble and place reusable content in a file
that can be included from both a standalone manual and the thesis.

## Intended Repository Structure

The exact layout can remain simple:

```text
.
├── KeldyshInOutDiags.sty
├── README.md
├── LICENSE
├── CHANGELOG.md
├── CITATION.cff
├── doc/
│   ├── manual.tex
│   ├── manual-content.tex
│   └── references.bib
├── examples/
│   ├── minimal.tex
│   └── input-output.tex
└── testfiles/
    └── ...
```

`manual-content.tex` would contain the thesis-compatible body. `manual.tex`
would provide the standalone document class, title page, and bibliography.

## Compatibility Policy

The existing command names should initially remain available so current thesis
figures continue to compile. Internal refactoring can happen behind those
commands. Any future naming redesign should use compatibility wrappers and be
documented as a deprecation rather than silently breaking existing documents.

## Decisions Still Needed

- Choose the public license. LPPL 1.3c is conventional for LaTeX packages; a
  permissive software license is another option if broader reuse is preferred.
- Decide whether the repository name and package command casing should remain
  `KeldyshInOutDiags`.
- Decide whether GitHub release is the only target or whether CTAN submission
  should also shape the package layout.
- Decide which example diagrams may be published independently of the thesis.
- Choose an initial version number and release date after the API is stabilized.

