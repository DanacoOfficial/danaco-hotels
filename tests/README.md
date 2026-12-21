<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           tests/README.md -->
<!-- Responsibility:   Describes the directory tests/ of the repository. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-21 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# tests/

Tests of this repository against the Danaco project standard. The tests of the platform components live in the private source
repository.

| Directory | Content |
|---|---|
| `repository/` | layout test of the repository against the project profile |
| `standard/` | tests of the project standard check, the file headers and the migration rule |
| `git-test/` | tests of the full local verification |

`tests/run-all.sh` runs every `tests/**/test-*.sh` file and is called by the `pre-push` hook.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
