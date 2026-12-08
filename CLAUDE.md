# nodus-run-action — Claude instructions

## What this is, and where it sits

A composite GitHub Action (`action.yml`, bash steps only, no code to build) that
`pip install`s nodus-lang and then runs one or more of three modes: `file` (`nodus run`,
plus `args`), `test-path` (`nodus test`), `fmt-check` (`nodus fmt --check` on every `.nd`
file in the workspace). Users reference it as `Masterplanner25/nodus-run-action@v1`. It is
**not on PyPI**; a release is a git tag plus a GitHub release.

- No package dependency on nodus-lang: it installs `nodus-lang==<version>` when the
  `version` input is set, and the latest otherwise. `action.yml`'s `version` default is
  deliberately empty (latest) and is not a pin.
- **The README's `version:` examples are the pin new users copy**, so they go stale at
  every nodus-lang release. Because this is not a PyPI package, the Stage 6 content-hash
  sweep cannot see it; nodus-lang's `nodus_gate --consumers` is what flags it, against
  the `nodus-run-action` entry (`published`, `fingerprint`) in the language repo's
  `tools/consumers.json`.
- Working notes: `docs/ecosystem/COMPANION_REPOS.md` § nodus-run-action in the language
  repo (`C:\dev\Coding Language`).

## Testing

**CI is the test suite**: `.github/workflows/ci.yml` runs the action against itself
(`uses: ./`) on push and PR to `main`, using the fixtures in `tests/` (`hello.nd`,
`basic_test.nd`). It is **one job, `test`**, which branch protection requires, with one
step per case. First the #4 guards: `tests/check-action-inputs.sh` fails if
`action.yml` uses an input anywhere but as an `env:` value, the issue's `$(touch ...)`
payload is passed as `file` and must not run, and the action with no mode set must fail.
(The workflow file cannot contain the `${{ inputs.` text the check greps for: GitHub
evaluates it and rejects the whole file, so the check lives in a script.) The fixture
`tests/with space/it's.nd` keeps `fmt-check` honest about paths (#5), and an unformatted
file in a spaced path must make it fail. Then: run with latest, `nodus test`, `fmt-check`, run + fmt-check together,
run with the README's `args` example, then run pinned to 4.0.5 and to 4.0.4 (last, since each install replaces the one before).
Add a case as a step, not a job: a new job is a new check name that protection does not
require. Judge a run by its steps:

```powershell
gh run list -R Masterplanner25/nodus-run-action -L 5
gh run view <run-id> -R Masterplanner25/nodus-run-action --json jobs
```

**CI on `main` is green again** since #2 (2026-12-05) reformatted `tests/basic_test.nd`.
From the nodus-lang 5.17.0 pin until then, the two jobs that run `fmt-check` against the
latest nodus-lang failed with `File not formatted: ./tests/basic_test.nd`, because the
formatter started putting a single-statement `fn() { ... }` body on one line. A
formatter change in a nodus-lang release can turn those two jobs red the same way.

To check the fixtures locally against the language repo's working tree:

```powershell
cd C:\dev\nodus-run-action\tests
& "C:/dev/Coding Language/.venv/Scripts/python.exe" "C:/dev/Coding Language/nodus.py" fmt --check basic_test.nd hello.nd
& "C:/dev/Coding Language/.venv/Scripts/python.exe" "C:/dev/Coding Language/nodus.py" test basic_test.nd
& "C:/dev/Coding Language/.venv/Scripts/python.exe" "C:/dev/Coding Language/nodus.py" run hello.nd
```

Use `python nodus.py fmt`, not an installed `nodus.exe`, so the formatter is the one the
language repo's CI checks.

## Version

There is no version file. The version is the **git tag** (`vX.Y.Z`) plus the floating
**`v1`** tag. Pins of *nodus-lang* live in `README.md` (two `version: 'X.Y.Z'` examples;
the Inputs table's `e.g. 4.0.5` is an example, not a pin) and in `ci.yml` (4.0.4, 4.0.5).

## Release

The usual release is a README pin bump after a nodus-lang release:

1. Update both README `version:` examples. Add a `CHANGELOG.md` entry. For a release of
   changes already in `[Unreleased]` (as 1.0.31 was), the PR cuts `[Unreleased]` into a
   dated `[X.Y.Z]` section instead: `main` is protected, so the cut is a PR too.
2. PR to `main`, merge.
3. Tag `vX.Y.Z` at the merge commit and push it, then **move `v1` to the same commit**
   and push it (`git tag -f v1 <sha>`, `git push -f origin v1`: moving a tag needs
   force). The README tells users to pin `@v1`, and it once
   sat unmoved for six releases.
4. Verify against the remote, because `rev-parse` on an annotated tag returns the tag
   object rather than the commit:
   ```powershell
   git ls-remote origin 'refs/tags/v1*'
   ```
   `refs/tags/v1` must show the same commit as the new `vX.Y.Z` (or its `^{}` line).
5. Create the GitHub release for `vX.Y.Z`, then update `published` and `fingerprint` for
   `nodus-run-action` in the language repo's `tools/consumers.json`.

No token is involved. **Never write a token into any file in any repo.**

## Repo mechanics

- **Default branch is `main`, and it is protected**: changes go through a PR, the `test`
  check must pass on a branch up to date with `main`, admins included, and the user
  merges. Merged branches are deleted automatically. Commit with the
  `Co-Authored-By: Claude <model you are running> <noreply@anthropic.com>` trailer.
- A commit or PR body with `fix`/`close`/`resolve` before `#N` closes issue N on merge,
  even after "not". Issue numbers here are usually nodus-lang's; write `nodus-lang#N`.
- `CHANGELOG.md` entries go in `[Unreleased]` in the same PR as the change. Every
  release from 1.0.31 has an entry; 1.0.10 to 1.0.30 (and 1.0.2 to 1.0.7) have none, and
  a note below 1.0.31 points readers to the GitHub releases for those.
- `Session Handoff Summary.md` at the root is gitignored: local notes on where work
  stopped, replaced each session, never committed.
- Write files containing backslashes with the editor tools, not shell heredocs.
