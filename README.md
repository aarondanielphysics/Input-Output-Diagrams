# KeldyshInOutDiags

`KeldyshInOutDiags` is a LaTeX package for drawing Feynman-like diagrams used
in Keldysh input-output theory. It is built on TikZ and provides compact
commands for vertices, Green's-function propagators, loops, and input/output
operators.

> **Project status:** research software under cleanup. The drawing commands are
> usable, but the implementation, manual, tests, and release packaging are
> being prepared for a first public version.

## Features

- Retarded, advanced, and Keldysh propagators
- Straight, upward-curved, and downward-curved propagators
- Equal-time classical-classical loops
- Input creation and annihilation operators
- Advanced and Keldysh output operators
- Eight automatically generated attachment points around each vertex
- Optional visual scaling for diagram elements

## Requirements

- A LaTeX2e distribution
- TikZ/PGF
- The LaTeX `ifthen` package

These dependencies are included in common TeX Live and MiKTeX installations.

## Installation

For a single project, place `KeldyshInOutDiags.sty` beside the document that
uses it and add:

```latex
\usepackage{KeldyshInOutDiags}
```

For system-wide installation, place the package in a local TeX tree and refresh
the TeX filename database according to the instructions for your distribution.

## Quick Start

```latex
\documentclass{standalone}
\usepackage{KeldyshInOutDiags}

\begin{document}
\begin{tikzpicture}
  \coordinate (V1) at (0,0);
  \coordinate (V2) at (4,0);

  \vertexcoordinates{V1}
  \vertexcoordinates{V2}

  \Gret{V1}{V2}
  \destroyinput{V1TL}{V1}
  \createoutputK{V2BR}{V2}
\end{tikzpicture}
\end{document}
```

Calling `\vertexcoordinates{V1}` draws the vertex and creates the attachment
coordinates `V1T`, `V1TR`, `V1R`, `V1BR`, `V1B`, `V1BL`, `V1L`, and `V1TL`.

## Command Overview

### Propagators

| Meaning | Straight | Upward arc | Downward arc |
| --- | --- | --- | --- |
| Retarded | `\Gret` | `\Gretup` | `\Gretdown` |
| Advanced | `\Gadv` | `\Gadvup` | `\Gadvdown` |
| Keldysh | `\Gkel` | `\Gkelup` | `\Gkeldown` |

Each propagator has the form:

```latex
\Gret[scale]{start coordinate}{end coordinate}
```

The optional scale defaults to `1`.

### Loops

```latex
\clloop[scale]{vertex coordinate}{arrow angle}
```

### Input Operators

```latex
\createinput[scale]{leg coordinate}{vertex coordinate}
\destroyinput[scale]{leg coordinate}{vertex coordinate}
```

### Output Operators

```latex
\createoutput[scale]{leg coordinate}{vertex coordinate}
\destroyoutput[scale]{leg coordinate}{vertex coordinate}
\createoutputK[scale]{leg coordinate}{vertex coordinate}
\destroyoutputK[scale]{leg coordinate}{vertex coordinate}
```

The `K` variants use a Keldysh rather than advanced propagator segment.

## Scaling

The current API expects the optional command scale to match any manual scaling
of the TikZ coordinate vectors:

```latex
\begin{tikzpicture}
  \pgfsetxvec{\pgfpoint{0.5cm}{0}}
  \pgfsetyvec{\pgfpoint{0}{0.5cm}}

  \coordinate (V1) at (0,0);
  \coordinate (V2) at (4,0);
  \vertexcoordinates{V1}
  \vertexcoordinates{V2}
  \Gret[0.5]{V1}{V2}
\end{tikzpicture}
```

This interface is planned for simplification before the first stable release.

## Documentation

The current draft manual is in `main.tex`. It documents all public drawing
commands, but still depends on the research-specific `preamble.sty`. The
standalone and thesis-compatible manual rewrite is tracked in
[`ROADMAP.md`](ROADMAP.md).

## Development

The canonical implementation is `KeldyshInOutDiags.sty`. `copy.sty` is an
older near-duplicate and should not be used for new documents.

The current validation baseline is:

```sh
pdflatex fig1.tex
chktex KeldyshInOutDiags.sty
```

Automated regression tests and GitHub Actions are planned.

## Contributing

Bug reports and focused pull requests will be welcome once the first public
version is published. Useful reports should include a minimal `.tex` example,
the LaTeX engine, and the relevant log output.

## Citation

Citation metadata will be added before the first public release. Until then,
please cite the associated thesis or publication in which the package is used.

## License

No public license has been selected yet. The repository should not be treated
as open-source until a `LICENSE` file is added.

