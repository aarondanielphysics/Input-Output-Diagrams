# InOutDiags

[![LaTeX](https://github.com/aarondanielphysics/Input-Output-Diagrams-/actions/workflows/latex.yml/badge.svg)](https://github.com/aarondanielphysics/Input-Output-Diagrams-/actions/workflows/latex.yml)

`InOutDiags` is a LaTeX/TikZ package for drawing Feynman-like diagrams
used in Keldysh input-output theory. It provides commands for vertices,
Green's-function propagators, classical-classical loops, and input/output
operators.

Version 0.2.0 preserves the command names and argument forms used by the
original research package while replacing its repeated internals with scoped,
configurable helpers.

## Features

- Retarded, advanced, and Keldysh propagators
- Straight, upward-curved, and downward-curved variants
- Equal-time classical-classical loops
- Input creation and annihilation operators
- Advanced and Keldysh output operators
- Eight generated attachment points around every vertex
- Legacy command-level scaling and a complete-diagram scaling style
- Compatibility tests for every public command and operator orientation

## Example Usage in Research

`InOutDiags` was developed for and used to create the diagrams in:

> Aaron Daniel, Matteo Brunelli, Aashish A. Clerk, and Patrick P. Potts,
> “Path integral approach to input-output theory,”
> *Physical Review Research* **8**, 023012 (2026).
> [https://doi.org/10.1103/tds9-2tyz](https://doi.org/10.1103/tds9-2tyz)

The paper uses diagrammatic Schwinger-Keldysh methods to calculate output-field
statistics in quantum input-output theory, including applications to a
finite-temperature Kerr nonlinear oscillator.

## Requirements

- LaTeX2e
- TikZ/PGF

The package loads the required TikZ libraries automatically.

## Installation

Place `InOutDiags.sty` beside your document and load it with:

```latex
\usepackage{InOutDiags}
```

Alternatively, install the file in a local TeX tree and refresh your TeX
distribution's filename database.

## Quick Start

```latex
\documentclass{standalone}
\usepackage{InOutDiags}

\begin{document}
\begin{tikzpicture}
  \coordinate (V1) at (0,0);
  \coordinate (V2) at (4,0);

  \vertexcoordinates{V1}
  \vertexcoordinates{V2}

  \destroyinput{V1TL}{V1}
  \Gret{V1}{V2}
  \createoutputK{V2BR}{V2}
\end{tikzpicture}
\end{document}
```

Calling `\vertexcoordinates{V1}` draws the vertex and creates `V1T`, `V1TR`,
`V1R`, `V1BR`, `V1B`, `V1BL`, `V1L`, and `V1TL`.

## Command Overview

| Meaning | Straight | Upward arc | Downward arc |
| --- | --- | --- | --- |
| Retarded | `\Gret` | `\Gretup` | `\Gretdown` |
| Advanced | `\Gadv` | `\Gadvup` | `\Gadvdown` |
| Keldysh | `\Gkel` | `\Gkelup` | `\Gkeldown` |

Propagators use:

```latex
\Gret[scale]{start coordinate}{end coordinate}
```

Loops use:

```latex
\clloop[scale]{vertex coordinate}{arrow angle}
```

Input and output operators use:

```latex
\createinput[scale]{leg coordinate}{vertex coordinate}
\destroyinput[scale]{leg coordinate}{vertex coordinate}

\createoutput[scale]{leg coordinate}{vertex coordinate}
\destroyoutput[scale]{leg coordinate}{vertex coordinate}
\createoutputK[scale]{leg coordinate}{vertex coordinate}
\destroyoutputK[scale]{leg coordinate}{vertex coordinate}
```

The optional legacy scale defaults to `1`.

## Scaling and Configuration

For new diagrams, scale the complete picture with:

```latex
\begin{tikzpicture}[in-out diagram=0.6]
  ...
\end{tikzpicture}
```

Geometry can be configured globally:

```latex
\inoutset{
  attachment distance=2.5,
  arc height=1.2,
  loop radius=0.9,
}
```

TikZ styles can also be overridden:

```latex
\tikzset{
  in-out diagrams/line/.style={semithick,blue},
  in-out diagrams/vertex/.style={fill=blue},
}
```

The complete key reference is in the manual.

## Documentation

- [`main.tex`](main.tex) is the root manual entry point.
- [`doc/manual.tex`](doc/manual.tex) is the standalone manual wrapper.
- [`doc/manual-content.tex`](doc/manual-content.tex) can be included in a
  thesis after loading the package.
- [`examples/`](examples/) contains minimal, mixed, and scaling examples.

Build the manual with:

```sh
make manual
```

The PDF is written to `build/main.pdf`.

## Development

Run all local builds and compatibility checks:

```sh
make all
make lint
```

Select another engine with:

```sh
make clean
make TEX=xelatex test
```

GitHub Actions runs the examples and test fixtures with pdfLaTeX, LuaLaTeX,
and XeLaTeX.

## Compatibility

Version 0.2.0 retains all 16 original drawing commands and their optional scale
arguments. The refactor was checked against legacy rendered output for every
propagator and all eight input/output attachment directions.

The package was renamed from `KeldyshInOutDiags` to `InOutDiags` in version
0.2.0. A compatibility wrapper keeps existing
`\usepackage{KeldyshInOutDiags}` documents working, and the former
`\keldyshset`, `keldysh diagram`, and `keldysh in-out/...` configuration names
remain available as aliases. New documents should use the `InOutDiags` names
shown above.

The former generic helper names `\gettikzxy`, `\xd`, and `\yd` remain available
as compatibility aliases, but new documents should not rely on them.

## Contributing

See [`CONTRIBUTING.md`](CONTRIBUTING.md). Bug reports should include a minimal
compilable document, the LaTeX engine, and relevant log output.

## Citation

Citation metadata is provided in [`CITATION.cff`](CITATION.cff). GitHub can
generate a formatted citation through the repository's **Cite this repository**
menu.

## License

Copyright 2022-2026 Aaron Daniel.

This project is distributed under the LaTeX Project Public License, version
1.3c or later. See [`LICENSE`](LICENSE).
