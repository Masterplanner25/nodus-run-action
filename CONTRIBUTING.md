# Contributing to nodus-run-action

The action is `action.yml`: a composite of bash steps, with nothing to build or install.

## Testing

**CI is the test suite.** `.github/workflows/ci.yml` runs the action from the checkout
(`uses: ./`) the way a user's workflow would, against the fixtures in `tests/`. It is one
job named `test`, with one step per case. Add a case as a step, not a new job: branch
protection requires the `test` check, and a new job would be a check it does not require.

To try the fixtures locally, install nodus-lang and run what the action runs:

```bash
pip install nodus-lang
cd tests
nodus fmt --check basic_test.nd hello.nd
nodus test basic_test.nd
nodus run hello.nd
```

A formatter change in a nodus-lang release can make `nodus fmt --check` fail on a fixture
that has not changed; reformat the fixture with that release's `nodus fmt`.

## Writing a step

Pass every input to a `run:` script through `env:` and quote it (`"$NODUS_FILE"`). Never
write `${{ inputs.* }}` inside `run:`: GitHub substitutes it into the script text before
bash parses it, so an input containing a quote or `$(...)` becomes shell code.

## Submitting changes

`main` is protected: every change, the maintainer's included, goes through a pull
request, and nothing merges until the `test` check passes on a branch up to date with
`main`.

1. Create a branch from `main` (or from a fork).
2. Add a CI step for any new behaviour.
3. Add an entry under `[Unreleased]` in `CHANGELOG.md` in the same pull request, for any
   change a user could notice. Reference the issue number.
4. Open a pull request saying what changes and why.

Releases are made by the maintainer: a `vX.Y.Z` tag, the floating `v1` tag moved to the
same commit, and a GitHub release.

## Security

Report vulnerabilities privately; see [SECURITY.md](SECURITY.md).
