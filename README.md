# nodus-run-action

GitHub Action for running [Nodus](https://github.com/Masterplanner25/Nodus) scripts in CI.
Installs `nodus-lang` from PyPI and exposes three modes: script execution, test suite, and format check.

## Usage

### Run a .nd script

```yaml
- uses: Masterplanner25/nodus-run-action@v1
  with:
    file: scripts/deploy.nd
```

### Run a test suite

```yaml
- uses: Masterplanner25/nodus-run-action@v1
  with:
    test-path: tests/
```

### Enforce formatting

```yaml
- uses: Masterplanner25/nodus-run-action@v1
  with:
    fmt-check: 'true'
```

### Combine modes

All three inputs can be used together in one step:

```yaml
- uses: Masterplanner25/nodus-run-action@v1
  with:
    file: scripts/build.nd
    test-path: tests/
    fmt-check: 'true'
```

### Full workflow example

```yaml
name: CI

on: [push, pull_request]

jobs:
  nodus:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Run Nodus tests
        uses: Masterplanner25/nodus-run-action@v1
        with:
          test-path: tests/
          fmt-check: 'true'
          version: '6.6.1'
```

## Inputs

| Input | Required | Default | Description |
|-------|----------|---------|-------------|
| `file` | No | `''` | Path to a `.nd` file to run with `nodus run` |
| `test-path` | No | `''` | File or directory to run with `nodus test` |
| `fmt-check` | No | `false` | Run `nodus fmt --check` on all `.nd` files in the workspace, except under `./.git`, `./.venv` and `./node_modules` |
| `version` | No | latest | `nodus-lang` version to install (e.g. `4.0.5`) |
| `args` | No | `''` | Extra arguments appended to `nodus run` (ignored for test/fmt modes) |

At least one of `file`, `test-path`, or `fmt-check: 'true'` must be set.

## Version pinning

Pin to a specific action release for reproducible builds:

```yaml
- uses: Masterplanner25/nodus-run-action@v1.0.0
  with:
    file: main.nd
    version: '6.6.1'   # also pin the nodus-lang version
```

## Pass arguments to nodus run

```yaml
- uses: Masterplanner25/nodus-run-action@v1
  with:
    file: scripts/migrate.nd
    args: '--allow-paths /tmp'
```

## Requirements

- `bash`, and a `pip` on `PATH`. The action runs `pip install nodus-lang` into whatever
  Python that `pip` belongs to; run `actions/setup-python` first to choose one. The
  action's own CI runs on `ubuntu-latest` with the runner's preinstalled Python.
- `nodus-lang` is installed fresh each run; no pre-installation needed.

## Contributing and security

[CONTRIBUTING.md](CONTRIBUTING.md) says how the action is tested and how changes land.
Report vulnerabilities privately; see [SECURITY.md](SECURITY.md), which also covers what
a run executes and what to pin.

## License

MIT
