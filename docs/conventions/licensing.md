<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           docs/conventions/licensing.md -->
<!-- Responsibility:   License and producer headers of files. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-21 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# License and file headers

## License

The repository is owned by Danaco Holding Group Sp. z o.o.; the "All rights reserved" statement of the `LICENSE` file applies.
No license to copy, modify or distribute is granted. Third-party components keep their own licenses;
their names, versions and sources are listed in `NOTICE`.

## File header

Every text file that has a comment syntax starts with the producer header (after the `#!` line or the encoding declaration,
when present):

```text
Copyright (c) <year> Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved.
Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl
https://github.com/DanacoOfficial | support@danaco-group.pl

Module:           <file path>
Responsibility:   <what the file is responsible for, one sentence>
Dependencies:     <dependencies or none>
Author:           Danaco Official
Version:          <version>, <YYYY-MM-DD>
License:          see the LICENSE file or https://www.danaco-group.pl
```

Every line is a comment in the syntax of the file (`#`, `<!-- -->`, `//`, `/* */`, `--`).

Every source file, script, configuration file with comments and document has the full header with the six fields. The header is at
the start of the file, after the `#!` line, the encoding line, the front matter block, `<!DOCTYPE>` or the XML declaration, when the file has them.

## Footer

Every file with a header ends with a footer of three comment lines in the syntax of the file: the copyright, the license terms and the support
contact (`Support: support@danaco-group.pl`).

## Files without a header

`LICENSE`, `NOTICE`, binary files, JSON files, generated and minified files and external files (`vendor`, dependency
lock files) have no header; the list of exemptions is in the `header_exempt` field of `.github/project-standard.json`. The check is
the `headers.required` rule of `tools/standard/check-project-standard.py` (pre-commit: changed files; pre-push and full verification: all
files). Missing headers and footers are added by `python3 -I tools/standard/add-headers.py` (preview) and `--write` (write).

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
