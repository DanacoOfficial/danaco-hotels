#!/usr/bin/env bash
# Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
# Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
# https://github.com/DanacoOfficial | support@danaco-group.pl
#
# Module:           tools/ci/check-commits.sh
# Responsibility:   Checks Conventional Commits and DCO sign-off of a range of commits.
# Dependencies:     git
# Author:           Danaco Official
# Version:          0.1.0, 2026-12-21
# License:          see the LICENSE file or https://www.danaco-group.pl

# Check of the commits of a range: Conventional Commits 1.0.0 (type, scope, subject up to 72 characters) and the DCO sign-off.
# Usage: check-commits.sh BASE HEAD
set -euo pipefail

base=${1:?base of the range}
head=${2:?head of the range}
pattern='^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\([a-z0-9._-]+\))?!?: [^ ].*$'
failures=0

for commit in $(git rev-list --no-merges "$base..$head"); do
  subject=$(git log -1 --format=%s "$commit")
  if ! printf '%s' "$subject" | grep -Eq "$pattern" || [ "${#subject}" -gt 72 ]; then
    echo "commit $commit: subject does not follow Conventional Commits 1.0.0 (up to 72 characters): $subject" >&2
    failures=$((failures + 1))
  fi
  if ! git log -1 --format=%B "$commit" | grep -Eq '^Signed-off-by: .+ <.+>$'; then
    echo "commit $commit: missing DCO sign-off (Signed-off-by)" >&2
    failures=$((failures + 1))
  fi
done

if [ "$failures" -ne 0 ]; then
  exit 1
fi
echo "check-commits: commits are valid"

# Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
# Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
# Support: support@danaco-group.pl
