<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           README.md -->
<!-- Responsibility:   Documents Danaco Hotels. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-21 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/assets/banner-dark.png">
  <img src=".github/assets/banner.png" alt="Danaco Hotels" width="100%">
</picture>
</p>

> **About.** Danaco Hotels: hotel platform for Imperis Hotels — brand website, direct booking, property management, channel manager, CRM and a guest app for Android, in Polish, English and German. Product page; source code is private. Part of [Danaco Official](https://github.com/DanacoOfficial), owned by Danaco Holding Group Sp. z o.o.

# Danaco Hotels

Danaco Hotels: hotel platform for Imperis Hotels — brand website, direct booking, property management, channel manager, CRM and a guest app for Android, in Polish, English and German. Product page; source code is private.

## Status

Version `0.1.0`, before the first release. Project profile: `aplikacja`. The project follows the Danaco project
standard.

## Repository layout

Directories required by the `aplikacja` profile: `apps deploy docs tests`. A directory is added when the project uses it;
empty directories are not created.

| Path | Purpose |
|---|---|
| `docs/` | documentation; working rules in `docs/conventions/` |
| `tests/` | cross-cutting tests; the repository layout test in `tests/repository/` |
| `tools/ci/` | check scripts used by the git hooks and the full verification |
| `tools/git-test/` | full local verification: the `git-test.py` script with levels passes the call to the `danaco_git_test` package of the Danaco MCP server (`tools/git-test/README.md`) |
| `.github/` | issue and PR templates, the CODEOWNERS file, the verification configuration (`git-test.json`, `git-test-exceptions.tsv`) |
| `.githooks/` | the `pre-commit` and `pre-push` hooks |
| `.env.example` | template of the environment variables without values |

## Checks

- `pre-commit` hook: file headers, `tools/git-test/git-test.py --level pre-commit` (static analysis of the changed files, configurability, project standard, gitleaks on the staged changes).
- `pre-push` hook: gitleaks on the pushed range, `tools/git-test/git-test.py --level pre-push` (tests affected by the change) and `tests/run-all.sh`.
- Before a pull request enters the merge queue: the branch is up to date with `main` and `tools/git-test/git-test.py --level full` exits with code 0. The checks run only locally: GitHub Actions is disabled and the ruleset requires no commit statuses.
- The hooks are enabled with `git config core.hooksPath .githooks`.

## Working on the code

Branches, commits, releases and naming are described in `docs/conventions/`, and the contribution rules in `CONTRIBUTING.md`.
Changes reach `main` only through a pull request and the merge queue.

## Security

Vulnerabilities are reported privately as described in `SECURITY.md`; no public issue is opened for that purpose.

## License

All rights reserved, Danaco Holding Group Sp. z o.o. The terms are in the `LICENSE` file.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
