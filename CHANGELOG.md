<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           CHANGELOG.md -->
<!-- Responsibility:   Records notable changes of Danaco Hotels. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-21 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# Changelog

The format follows [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/), and versioning follows
[Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html). Entries go into the sections `Added`, `Changed`,
`Deprecated`, `Removed`, `Fixed`, `Security`; a release gets the section `## [version] - YYYY-MM-DD`.

## [Unreleased]

### Added

- Workflow of the github variant of the full local verification (`.github/workflows/git-test.yml`), started only by manual dispatch
  and fetching the verification package from the private source repository and the danaco-quality-check program from the private programs repository with the `DANACO_GIT_TEST_TOKEN` secret;
  the `names` area is skipped because the names dictionary is not available on GitHub machines.
- Danaco repository template (profile `aplikacja`): community documents, working rules in `docs/conventions/`,
  full local verification, git hooks and the repository layout test.
- Product page of Danaco Hotels: product overview, capabilities, hotels, languages, public architecture, applications and
  hosting model.

### Changed

- The product page shows the website of the development version in English and Polish, and lists the state of every feature.
- Test, deployment and documentation indexes describe the existing directories and link every working rule.
- The `git-test` workflow runs its actions on Node.js 24 (`actions/checkout@v7`, `actions/setup-python@v7`,
  `actions/setup-node@v7`, `pnpm/action-setup@v6`, `actions/cache@v6`, `actions/upload-artifact@v7`); the Node.js 20
  versions produced a deprecation warning in every run.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
