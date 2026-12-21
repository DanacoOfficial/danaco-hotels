<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           docs/conventions/naming.md -->
<!-- Responsibility:   Language and rules of naming. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-21 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# Naming

## Language

Everything in the repository is in English: file and directory names, code identifiers, configuration keys, environment
variables, flags, routes and JSON fields, as well as comments, documentation and interface texts.

## Rules

- a name describes the function or the content; it uses no metaphors, private abbreviations or codes;
- files and directories: lowercase letters, digits and hyphens (`check-headers.sh`, `release-notes.md`); exceptions come from tools
  (`README.md`, `LICENSE`, `CHANGELOG.md`, `CODEOWNERS`);
- environment variables: `UPPERCASE_WITH_UNDERSCORES` in English, with the project prefix when they could collide;
- repository and project directory: `danaco-<name>`, lowercase letters and hyphens;
- branches: `<type>/<description>`; release tags: `v<MAJOR>.<MINOR>.<PATCH>`;
- interface labels are short and describe the action.

## Check

The project standard check (`tools/standard/check-project-standard.py`) verifies the names of the changed files.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
