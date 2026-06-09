# Contributing

Contributions are welcome, especially minimal bug reports and focused fixes
that preserve compatibility with existing diagrams.

## Reporting a Bug

Include:

- a minimal compilable `.tex` file;
- the LaTeX engine and TeX distribution version;
- the relevant log output;
- the expected and actual diagram behavior.

## Development

Run the complete local checks with:

```sh
make all
make lint
```

Use another supported engine with, for example:

```sh
make clean
make TEX=xelatex test
```

Changes to drawing behavior should add or update a fixture in `testfiles/`.
Existing public command names and argument forms must remain compatible unless
a breaking release is explicitly planned.

## Pull Requests

Keep changes narrowly scoped and describe:

- the behavior being changed;
- compatibility implications;
- tests or example documents used for verification.

By contributing, you agree that your contribution may be distributed under the
LaTeX Project Public License, version 1.3c or later.
