#!/usr/bin/env bash
# Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
# Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
# https://github.com/DanacoOfficial | support@danaco-group.pl
#
# Module:           tests/repository/test-layout.sh
# Responsibility:   Checks the layout of the repository against the template and its profile.
# Dependencies:     tools/standard/check-project-standard.py
# Author:           Danaco Official
# Version:          0.1.0, 2026-12-21
# License:          see the LICENSE file or https://www.danaco-group.pl

# Test of the repository against the Danaco template: required files, profile directories, headers and no forbidden directories.
set -euo pipefail

cd "$(dirname "$0")/../.."
profile="aplikacja"
required_directories="apps deploy docs tests"
failures=0

fail() {
  echo "test-layout: $1" >&2
  failures=$((failures + 1))
}

required_files="README.md CONTRIBUTING.md SECURITY.md CHANGELOG.md LICENSE NOTICE CODE_OF_CONDUCT.md .gitignore .editorconfig .gitattributes .github/CODEOWNERS .github/PULL_REQUEST_TEMPLATE.md .githooks/pre-commit .githooks/pre-push docs/conventions/commits.md .github/project-standard.json tools/standard/check-project-standard.py tools/git-test/git-test.py .github/git-test.json"

for file in $required_files; do
  [ -s "$file" ] || fail "missing or empty file: $file"
done
for directory in $required_directories; do
  [ -d "$directory" ] || fail "missing directory required by the profile $profile: $directory"
done
grep -q "All rights reserved" LICENSE || fail "LICENSE does not contain All rights reserved"
grep -Eq '^\* +@' .github/CODEOWNERS || fail "CODEOWNERS has no owner for all files"
for forbidden in materials artifacts; do
  [ ! -e "$forbidden" ] || fail "directory not allowed in the repository: $forbidden"
done
python3 -I tools/standard/check-project-standard.py --full --mode block >/dev/null || fail "the repository does not meet the project standard (tools/standard/check-project-standard.py)"

if [ "$failures" -ne 0 ]; then
  exit 1
fi
echo "test-layout: the repository layout matches the profile $profile"

# Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
# Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
# Support: support@danaco-group.pl
