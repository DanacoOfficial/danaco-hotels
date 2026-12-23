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

- a change enters `main` only through a pull request with 0 approvals and without a review by code owners (organization rule); the commits
  are signed; `main` cannot be deleted (enterprise rule);
- one pull request is one commit: the pull request is merged by squash (`gh pr merge <number> --squash`), without a review, an approval by a
  maintainer or a merge queue; the title of the commit follows Conventional Commits and has no length limit;
- tests and checks run only locally: `tools/git-test/git-test.py --level full` is a report, and a red result before a release is a warning on
  which Danaco Official decides; no test or code analysis runs on GitHub (no workflows, GitHub Actions disabled in the repository settings);
- a tag `v*` cannot be deleted or changed (organization rule; the administrator excepted);
- a push to `main` from a clone gets a reminder from the `pre-push` hook, not a block.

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
