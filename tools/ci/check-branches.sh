#!/usr/bin/env bash
# Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
# Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
# https://github.com/DanacoOfficial | support@danaco-group.pl
#
# Module:           tools/ci/check-branches.sh
# Responsibility:   Checks the branches of the GitHub repository and the bases of its open pull requests against the branch rules.
# Dependencies:     gh
# Author:           Danaco Official
# Version:          0.1.0, 2026-12-23
# License:          see the LICENSE file or https://www.danaco-group.pl

# Checks the branch rules of docs/conventions/branches-and-releases.md: one open branch release-X.Y.Z, no branch release/<name>,
# and only the release branch or hotfix/<description> targets main. A branch without a pull request is allowed.
# Usage: check-branches.sh [ORGANIZATION/NAME] (default: the GitHub repository of the current directory). Exit codes: 0 valid, 1 a broken rule.
set -euo pipefail

repository=${1:-$(gh repo view --json nameWithOwner --jq .nameWithOwner)}
release_pattern='^release-[0-9]+\.[0-9]+\.[0-9]+$'
failures=0

fail() {
  echo "check-branches: $1" >&2
  failures=$((failures + 1))
}

branches=$(gh api --paginate "repos/$repository/branches?per_page=100" --jq '.[].name')
pulls=$(gh api --paginate "repos/$repository/pulls?state=open&per_page=100" --jq '.[] | "\(.number) \(.head.ref) \(.base.ref)"')
releases=$(grep -E "$release_pattern" <<<"$branches" || true)
count=$(grep -c . <<<"$releases" || true)
[ "$count" -eq 1 ] || fail "exactly one open branch release-X.Y.Z is required, found: $count"
release=$(head -n 1 <<<"$releases")

while IFS= read -r branch; do
  if [ "$branch" = main ] || grep -Eq "$release_pattern" <<<"$branch"; then
    continue
  fi
  if [[ "$branch" == release/* ]]; then
    fail "branch $branch uses the form release/<name>; the release branch is release-X.Y.Z"
  fi
done <<<"$branches"

while read -r number head base; do
  if [ "$base" = main ] && [ "$head" != "$release" ] && [[ "$head" != hotfix/* ]]; then
    fail "pull request #$number targets main; change its base: gh pr edit $number --base $release"
  fi
done <<<"$pulls"

[ "$failures" -eq 0 ] || exit 1
echo "check-branches: the branches follow the rules"

# Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
# Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
# Support: support@danaco-group.pl
