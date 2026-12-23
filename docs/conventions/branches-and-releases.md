<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           docs/conventions/branches-and-releases.md -->
<!-- Responsibility:   Branch model, protection of main and releases. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-23 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# Branches and releases

## The state of main

`main` is the last release. A release or a hotfix changes it, only through a pull request; an ordinary change waits in the release branch.
Before the first release `main` holds only the project template.

## Branches

| Branch | Content | Created from | Merged into |
|---|---|---|---|
| `main` | the current release | — | — |
| `release-X.Y.Z` | the next release; the first one is `release-0.1.0` | `main` | `main`, at the release |
| `<type>/<description>` | one change, for example `fix/header-check` | `release-X.Y.Z` | `release-X.Y.Z` |
| `hotfix/<description>` | one urgent fix of any scope | `main` | `main`, then `release-X.Y.Z` |

- The type is the same as in commits (`feat`, `fix`, `docs`, `refactor`, `test`, `build`, `ci`, `chore`); the description uses lowercase letters and hyphens.
- The repository has exactly one open branch `release-X.Y.Z`. Branches `release/<name>` are not created.
- A change branch disappears after the merge: GitHub deletes it, and the author deletes it after a pull request is closed without a merge.
  A branch need not have a pull request.
- A pull request into `main` from a branch other than `release-X.Y.Z` and `hotfix/<description>` (from Dependabot, for example) gets a new base:
  `gh pr edit <number> --base release-X.Y.Z`.
- A change branch may have a working tree in a separate worktree directory; the working tree is removed after the merge.
- `tools/ci/check-branches.sh` checks these rules.

## Protection of branches and tags

- the branch `main` cannot be deleted (enterprise rule, every repository);
- a change enters `main` only through a pull request with 0 approvals and without a review by code owners (organization rule); the commits on
  `main` are signed;
- a tag `v*` cannot be deleted or changed; the administrator is the exception, because the tag of an unpublished release may be moved; the tags of
  published releases are protected;
- one pull request is one commit: a change and a hotfix enter by squash (`gh pr merge <number> --squash`), a release into `main` and `main` into
  the release branch enter by an ordinary merge (`--merge`); rebase is disabled; there is no review, no approval by a maintainer and no merge queue;
- a push to `main` from a clone gets a reminder from the `pre-push` hook, not a block;
- a red check before a release is a warning: Danaco Official decides about the publication;
- Linux and Windows are built and tested on the virtual machines of the server; GitHub Actions is disabled by default and only in a project that
  needs it serves macOS or the time when the machines are busy (actions pinned to a revision). The full verification run on the server
  posts the status `danaco/git-test`; a hotfix has no limit of scope.

## A change

1. The branch `<type>/<description>` is created from `release-X.Y.Z`.
2. The hooks `pre-commit`, `commit-msg` and `pre-push` pass. They are the same in every repository; the project's own checks are
   in `.githooks/project/pre-commit` and `.githooks/project/pre-push`.
3. The pull request into `release-X.Y.Z` is merged as one commit: `gh pr merge <number> --squash`; the title of the pull request is the title of the
   commit (Conventional Commits, no length limit), and its description carries the footers `Signed-off-by` and `Co-Authored-By`.

## A release

1. The release commit enters `release-X.Y.Z` through a pull request: the version number and the section `## [X.Y.Z] - YYYY-MM-DD` of `CHANGELOG.md`
   made from `[Unreleased]`. A project with a public repository also gets the public notes `X.Y.Z.md` in the directory `docs/releases/`, without
   internal names and addresses.
2. One command runs on the head of `release-X.Y.Z` pushed to GitHub:

   ```sh
   danaco-repository-release check X.Y.Z     # readiness; changes nothing
   danaco-repository-release prepare X.Y.Z   # the pull request into main and the full verification; publishes nothing
   danaco-repository-release publish X.Y.Z   # the whole release
   ```

3. A failure of the verification or of the build is fixed by a pull request into `release-X.Y.Z`, and the same command is run again.

`publish` runs in this order: readiness, the full verification `danaco-git-test`, `build`, the signed tag `vX.Y.Z`, `deploy`, the merge into `main`,
the GitHub Release with the test results, `channels`, `website`, `search`, `group`, `install`, the repository description, the branch of the next
release and the final check. The tag is created only after a passed verification and build. A repeated run skips the finished steps.

The recipe `.github/release.json` describes the stages of the project. Every stage is required: it holds a list of steps (`name`, `run`) or
`{"not_applicable": "reason"}` when the project does not have it. An empty stage stops the release.

| Stage | Content |
|---|---|
| `build` | build and signature of the release files, preview on staging |
| `deploy` | promotion to production with a rollback |
| `channels` | package catalogs and stores, for example winget |
| `website` | the product website: version, checks of content, links and SEO, deployment |
| `search` | IndexNow, the sitemap and Google Search Console |
| `group` | the version and the date on the Danaco Group website |
| `install` | installation of the new version on the machines of Danaco Official |

The public repository named by `public_repository` gets a release with notes and a summary of the test results, without code and findings.
Earlier releases stay on GitHub, and on the server according to the retention of the project releases.

A defect of a published release is fixed the same way in the next branch `release-X.Y.Z`; an urgent fix is published by an earlier release.

## Hotfix

A hotfix corrects `main` without a number, a tag and the full verification, with no limit of scope. The command
`danaco-repository-release hotfix <number>` merges a pull request from `hotfix/<description>` into `main` (squash), then `main` enters the open
release branch (`release-X.Y.Z`) by an ordinary merge, so the next release contains the hotfix.

## Versions

- The version has the form `X.Y.Z`. The last number grows in the next release: 0.1.0, 0.1.1, 0.1.2; after 0.1.9 comes 0.1.10.
- Danaco Official decides a change of the first or the middle number (option `--version-decided`).
- Pre-release versions have the form `1.2.0-rc.1`; build metadata follows a plus sign.
- A server release is built from a commit pushed to GitHub according to the `release.conf` file in the `deploy/` directory
  (when the project has server releases); the release identifier is `<YYYYMMDD-HHMMSS>-<commit>`.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
