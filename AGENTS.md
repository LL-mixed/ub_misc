# Repository Guidelines

- Put each standalone UB command's C source in a directory named for that
  command, using `snake_case` for directories and filenames. Keep build entry
  points in the root Makefile and document each command in `README.md`.
- Put behavioral tests in `tests/` and committed sample inputs in
  `tests/fixtures/`. Tests and builds must also work in a standalone checkout.
- Put build products in `out/` by default. Use `make clean` to remove the
  generated executable. Tests use temporary directories and clean them on exit.
- Run `make test` for CLI regressions. Use generated captures for local tests.
  Run hardware and QEMU integration on the appropriate remote validation host.
- Keep `ub-smi` read-only and preserve its command-line and JSON interfaces.
