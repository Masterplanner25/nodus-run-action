# Changelog — nodus-run-action

Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
Versioning: [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [Unreleased]

---

## [1.0.37] — 2027-01-01

The README's examples pin nodus-lang 6.9.0 (was 6.8.0). The action itself is unchanged.

### Changed

- **README examples pin `version: '6.9.0'`.** 6.9.0 is a security release, for anyone who
  runs Nodus code they did not write (GHSA-wrxh-g24r-p8xc). The pin is the version new
  users copy.

---

## [1.0.36] — 2027-01-01

The README's examples pin nodus-lang 6.8.0 (was 6.7.1). The action itself is unchanged.

### Changed

- **README examples pin `version: '6.8.0'`.** 6.8.0 is a security release, for anyone who
  runs Nodus code they did not write (GHSA-jcm2-32jj-vqcq). The pin is the version new
  users copy.

---

## [1.0.35] — 2027-01-01

The README's examples pin nodus-lang 6.7.1 (was 6.7.0). The action itself is unchanged.

### Changed

- **README examples pin `version: '6.7.1'`.** 6.7.1 fixes programs that failed when several
  were started at once in a project with no bytecode cache yet, which a fresh CI checkout
  is. The pin is the version new users copy.

---

## [1.0.34] — 2026-12-10

The README's examples pin nodus-lang 6.7.0 (was 6.6.1). The action itself is unchanged.

### Changed

- **README examples pin `version: '6.7.0'`.** 6.7.0 is a security release, for `nodus serve` and
  for hosts that run several programs at once; this action does neither. The pin is the
  version new users copy.

---

## [1.0.33] — 2026-12-09

The README's examples pin nodus-lang 6.6.1 (was 6.5.0). The action itself is unchanged.

### Changed

- **README examples pin `version: '6.6.1'`.** 6.6.0 and 6.6.1 fix workflows that dropped steps
  and reported success, so a `.nd` file that passed under an older pin may now fail, and
  rightly. The pin is the version new users copy.

---

## [1.0.32] — 2026-12-08

The README's examples pin nodus-lang 6.5.0 (was 6.4.0). The action itself is unchanged.

### Changed

- **README examples pin `version: '6.5.0'`.** 6.5.0 fixes `nodus dap` (debugging a
  program with imports, and running to the first breakpoint); nothing the action runs
  changed. The pin is the version new users copy.

---

## [1.0.31] — 2026-12-07

A security fix (#4) and a bug fix (#5). Anyone pinning `@v1` gets both once `v1`
moves to this release; a pin to an older `v1.0.N` keeps the injectable step.

### Security

- **#4: an input value can no longer run as shell code.** The "Validate inputs" step put
  `file`, `test-path` and `fmt-check` into its bash script as text, so a value containing
  `$(...)` or a quote was parsed as shell: a workflow passing attacker-influenced text
  (a branch name, a PR title, a changed-file path) into `file` or `test-path` ran it on
  the runner, with the job's token and secrets in reach. Present since v1.0.0. The step
  now reads them through `env:`, as every other step already did. CI runs the payload
  from the issue and fails if it executes, and a check fails if any input is used outside
  an `env:` value.

### Fixed

- **#5: `fmt-check` handles `.nd` paths with spaces and quotes.** It passed `find`'s
  output through plain `xargs`, which split `my scripts/a.nd` into two arguments and
  aborted on a `'` in a name, so a correctly formatted repository failed the check. Paths
  are now NUL-separated end to end (`find -print0 | xargs -0`). CI checks a fixture at
  `tests/with space/it's.nd`, and an unformatted file in a spaced path must fail.

### Added

- **`SECURITY.md` and `CONTRIBUTING.md`.** The supported versions, what a run executes
  and what to pin, how to report a vulnerability, how the action is tested, and how
  changes land.
- **CI runs the README's `args` example**, so the documented way of passing options to
  `nodus run` is tested.

---

**This file is incomplete.** Versions 1.0.10 to 1.0.30, and 1.0.2 to 1.0.7, have no
entry here. Every version is a git tag; most since 1.0.15 also have a
[GitHub release](https://github.com/Masterplanner25/nodus-run-action/releases) with
notes. For a tag without a release, `git log` between tags is the record.

---

## [1.0.9] — 2026-08-30

- Pin the README's `version:` examples to nodus-lang **5.8.0**, flagged by
  `nodus_gate --consumers` at the 5.8.0 release. The pin is what new users copy,
  so a stale one hands them an old runtime, and it is invisible to the Stage 6
  content-hash sweep because this is a GitHub Action rather than a PyPI package.

---

## [1.0.8] — 2026-08-29

- Pin the README's `version:` examples to nodus-lang **5.7.1**. They documented
  5.6.0, so they had gone stale across two nodus-lang releases — the 5.7.0 cycle
  stopped before this step because that release was found defective after its
  PyPI upload and was superseded without a GitHub release.

  The pin is what new users copy, so a stale one hands them an old runtime. It is
  invisible to the Stage 6 content-hash sweep, which works by hashing published
  sdists and this is a GitHub Action; `nodus_gate --consumers` is what catches
  it, and did.

  `action.yml`'s `version` default is deliberately empty (meaning latest) and is
  not a pin — only the README examples are.

---

## [1.0.1] — 2026-08-19

### Docs

- Pin the README's `version:` examples to nodus-lang **5.0.4**. They documented
  4.0.5 — five releases back — and that pin is what new users copy, so it was
  handing them an old runtime.

No behaviour change; `action.yml` still defaults to `latest`.

Surfaced by nodus-lang's Gate 3c (`nodus_gate --consumers`). This action is not
packaged, so nodus-lang's Stage 6 sweep — which detects drift by hashing
published sdists and wheels — has nothing to hash and could never have seen it.

---

## [1.0.0] — 2026-06-15

Initial release.

### Added

- **`file` input** — runs a `.nd` script with `nodus run`
- **`test-path` input** — runs a test file or directory with `nodus test`
- **`fmt-check` input** — enforces formatting with `nodus fmt --check` across all `.nd` files in the workspace
- **`version` input** — pins the installed `nodus-lang` version; defaults to latest
- **`args` input** — extra flags forwarded to `nodus run`
- Input validation: error with actionable message if no mode is selected
- Self-test CI workflow covering all modes and a version matrix (4.0.4, 4.0.5)
- Fixture scripts in `tests/`: `hello.nd` (smoke run), `test_basic.nd` (language correctness)

[1.0.0]: https://github.com/Masterplanner25/nodus-run-action/tree/v1.0.0
