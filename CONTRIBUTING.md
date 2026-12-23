<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           CONTRIBUTING.md -->
<!-- Responsibility:   States the rules of contributing to Danaco Hotels. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-21 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# Contributing

This document applies to everyone who changes the `danaco-hotels` repository. The details are in `docs/conventions/`.

## Change flow

1. A short-lived branch from `main` named `<type>/<description>` (type as in commits), for example `fix/header-check`.
2. Commits follow Conventional Commits 1.0.0 with the DCO sign-off (`git commit -s`); the rules are in `docs/conventions/commits.md`.
3. The `pre-commit` and `pre-push` hooks (enabled with `git config core.hooksPath .githooks`) must pass; they are never bypassed
   with `--no-verify`.
4. A pull request with the template filled in, merged as one commit (`gh pr merge <number> --squash`), without a review or an approval
   by a maintainer and without a merge queue; `main` changes only through a pull request.
5. Tests and checks run only locally: the result of the full local verification `tools/git-test/git-test.py --level full` (the levels are
   described in `tools/git-test/README.md`) is a report, and a red check before a release is a warning.
   No test or code analysis runs on GitHub (no workflows, GitHub Actions disabled, no required statuses).
6. The project standard check (`tools/standard/check-project-standard.py`) runs in the hooks and in the full verification; its rules and configuration
   are described in `tools/standard/README.md`. The check files are not changed locally.

## DCO sign-off

Every commit has the line `Signed-off-by: Full Name <e-mail address>` (Developer Certificate of Origin 1.1,
https://developercertificate.org/). The `-s` option of `git commit` adds it. The sign-off means that the contribution may be
transferred to Danaco Holding Group Sp. z o.o. under the terms of the `LICENSE` file.

## Documentation and language

- everything is in English: comments, documentation, interface texts, file and directory names, identifiers, configuration keys,
  environment variables, flags and routes;
- naming rules: `docs/conventions/naming.md`.

## Changelog

A change visible to users gets an entry in the `[Unreleased]` section of `CHANGELOG.md` (Keep a Changelog 1.1.0).

## Conduct

`CODE_OF_CONDUCT.md` applies. Vulnerabilities are reported as described in `SECURITY.md`.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
