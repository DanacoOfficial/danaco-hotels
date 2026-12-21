<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- https://github.com/DanacoOfficial | support@danaco-group.pl -->
<!-- -->
<!-- Module:           docs/architecture.md -->
<!-- Responsibility:   Describes the public architecture of Danaco Hotels. -->
<!-- Dependencies:     none -->
<!-- Author:           Danaco Official -->
<!-- Version:          0.1.0, 2026-12-21 -->
<!-- License:          see the LICENSE file or https://www.danaco-group.pl -->

# Architecture overview

Danaco Hotels is developed as a monorepository of applications, services and shared packages, written in TypeScript.

| Layer | Components | Technology |
|---|---|---|
| Applications | brand website and booking engine, staff application, guest application for Android | Next.js, React Native with Expo |
| Platform services | modular platform API, channel synchronisation, notifications, AI concierge | NestJS and Node.js workers |
| Data | system of record, queues and caches, search, vector index | PostgreSQL, Valkey, Meilisearch, Qdrant |
| Design system | design tokens, web and native components, icons, e-mail templates | W3C Design Tokens, React, React Native, MJML |
| Partners | payments, sales channels, messaging, maps | Stripe, Booking.com, Google Hotel Center, SMSAPI, Firebase Cloud Messaging, OpenStreetMap |

## Principles

- One model of hotels, rooms, rates and guests shared by the website, the guest application, the staff application and the sales
  channels.
- Contracts first: every interface between components is described in OpenAPI or AsyncAPI before it is implemented.
- Every user-facing text in Polish, English and German, from one set of message catalogues.
- Least privilege for staff access and an audit trail of reservation, rate and payment changes.

<!-- Copyright (c) 2026 Danaco Official | Danaco Holding Group Sp. z o.o. All rights reserved. -->
<!-- Use is subject to license terms: see the LICENSE file or https://www.danaco-group.pl -->
<!-- Support: support@danaco-group.pl -->
