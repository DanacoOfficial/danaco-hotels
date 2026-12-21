<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           deploy/README.md -->
<!-- Responsibility:   Describes the hosting and operation model of Danaco Hotels. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-21 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# Hosting and operation

- The platform is hosted on infrastructure operated by Danaco Holding Group Sp. z o.o. in the European Union.
- Separate staging and production environments; staging uses synthetic data and test modes of the payment provider and the sales
  channels.
- Releases are built from reviewed commits of the main branch and production releases get signed version tags; database changes
  are applied by forward-only migrations.
- Traffic is served over TLS with HTTP/3 and strict security headers.

Deployment definitions are private and are not published in this repository.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
