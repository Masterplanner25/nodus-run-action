# Security Policy

## Supported versions

Fixes go into a new `v1.0.N` release, and the floating `v1` tag moves to it. Older
`v1.0.N` tags are not changed: a tag you pinned keeps meaning the same code.

| Version | Supported |
|---|---|
| `v1` (latest `v1.0.N`) | Yes |
| an older `v1.0.N` | No; move to the latest |

## What runs, and what you should pin

The action is a composite of bash steps. On each run it:

- installs `nodus-lang` from PyPI with the runner's `pip`: the version in the `version`
  input, or the latest release when it is empty;
- runs `nodus run`, `nodus test` and/or `nodus fmt --check` in your workspace, with the
  permissions of your job.

So a run executes code from two places: this action, at the ref you use, and the
nodus-lang release it installs. For a reproducible and reviewable build, pin both: the
action to a release tag (`@v1.0.N`) or, more strictly, a full commit SHA, and
`nodus-lang` with `version:`.

`nodus run` executes the `.nd` file you name with nodus-lang's CLI defaults, which do
**not** sandbox a script you wrote yourself (see nodus-lang's documentation). Use `args`
to pass limits such as `--allow-paths` when you need them.

## Reporting a vulnerability

Please **do not** open a public GitHub issue for security vulnerabilities.

Report security issues privately to: **shawnknight@the-master-plan.com**

Include a description, steps to reproduce, the action version, and the potential impact.
You will receive a response within 72 hours.

A vulnerability in the Nodus runtime itself (`nodus-lang`) belongs to
[Nodus](https://github.com/Masterplanner25/Nodus/security); report it there.
