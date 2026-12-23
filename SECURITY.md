<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           SECURITY.md -->
<!-- Responsibility:   Describes reporting of vulnerabilities in Danaco Hotels. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-21 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# Security Policy

## Reporting a vulnerability

Vulnerabilities are reported privately:

1. In the repository: **Report a vulnerability** in the Security tab (a private report to the maintainers).
2. When the repository does not offer this option: an e-mail to support@danaco-group.pl with the subject `[security] danaco-hotels`.

Do not open a public issue or a pull request that describes the vulnerability.

A report contains the version or commit, the system, the steps to reproduce, the impact and, optionally, a proposed fix.

## Timelines

| Stage | Deadline |
|---|---|
| Acknowledgement of receipt | 3 business days |
| Assessment and classification (CVSS 4.0) | 10 business days |
| Fix of critical and high vulnerabilities | 30 days |
| Disclosure (advisory and CVE) | after the fix is released, in agreement with the reporter |

## Supported versions

Security fixes cover the latest release of the `danaco-hotels` project. Until the first release, the `main` branch
is supported.

## Checks in the repository

- gitleaks in the `pre-commit` hook, in the `pre-push` hook and in the full verification (`tools/git-test/git-test.py`);
- a local dependency audit (osv-scanner with a local database) at the `release` level of the full verification;
- the GitHub organization security configuration for the repository visibility: the dependency graph, Dependabot alerts
  and Dependabot security updates are enabled; a public repository also has secret scanning with push protection
  and private vulnerability reporting enabled;
- CodeQL code scanning is disabled; GitHub Actions is disabled by default; only in a project that needs it does it serve macOS or the time when the machines are busy.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
