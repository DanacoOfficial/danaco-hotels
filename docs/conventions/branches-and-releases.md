<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           docs/conventions/branches-and-releases.md -->
<!-- Responsibility:   Branch model, protection of main and releases. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-21 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# Branches and releases

## Branch model

The model is trunk-based development: one long-lived branch `main` and short-lived change branches.

- Branch name: `<type>/<description>`, with the type as in commits (`feat`, `fix`, `docs`, `refactor`, `test`, `build`, `ci`, `chore`)
  and the description in lowercase letters with hyphens, for example `fix/header-check`.
- A change branch lives until it is merged; after the merge GitHub deletes it automatically.
- A change branch may have a working tree in a separate worktree directory; the working tree is removed after the merge.
- Release branches `release/*` are created only for a component that must maintain several release lines, on the instruction of Danaco Official.

## Protection of main

- a change enters through a pull request and the GitHub merge queue (merge commit); the "Merge queue" ruleset has no required
  commit statuses;
- tests and checks run only locally: a pull request enters the merge queue when the branch is up to date with `main`
  and `tools/git-test/git-test.py --level full` exits with code 0; no test or code analysis runs on GitHub (no workflows,
  GitHub Actions disabled in the repository settings);
- force-push and deletion of `main` are forbidden;
- the history of `main` contains merge commits, so the linear history requirement is not enabled (it conflicts with merge commits).

## Releases

- The version follows Semantic Versioning 2.0.0: `MAJOR.MINOR.PATCH`; `MAJOR` for an incompatible change, `MINOR` for
  a backward-compatible capability, `PATCH` for a fix.
- A release is a `v<version>` tag on a `main` commit and an entry `## [version] - YYYY-MM-DD` in `CHANGELOG.md` (Keep a Changelog 1.1.0).
- Pre-release versions have the form `1.2.0-rc.1`; build metadata follows a plus sign.
- A server release is built from a commit pushed to GitHub according to the `release.conf` file in the `deploy/` directory
  (when the project has server releases); the release identifier is `<YYYYMMDD-HHMMSS>-<commit>`.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
