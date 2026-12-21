#!/usr/bin/env bash
# Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
# Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
# https://github.com/DanacoOfficial | support@danaco-group.pl
#
# Module:           tests/run-all.sh
# Responsibility:   Runs every shell test under tests/.
# Dependencies:     none
# Author:           Danaco Official
# Version:          0.1.0, 2026-12-21
# License:          see the LICENSE file or https://www.danaco-group.pl

# Runs all shell tests `tests/**/test-*.sh`; the exit code is non-zero when any of them fails.
set -euo pipefail

cd "$(dirname "$0")/.."
failures=0
count=0
while IFS= read -r test_file; do
  count=$((count + 1))
  if bash "$test_file"; then
    echo "OK    $test_file"
  else
    echo "FAIL  $test_file" >&2
    failures=$((failures + 1))
  fi
done < <(find tests -name 'test-*.sh' -type f | sort)

echo "tests: $count run, $failures failed"
[ "$failures" -eq 0 ]

# Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
# Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
# Support: support@danaco-group.pl
