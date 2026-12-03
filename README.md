# Customer Support Analytics — Portfolio

[Português](README.pt-BR.md)

An analytics engineering project demonstrating the organization of support data and the presentation of operational indicators.

## What this portfolio contains

- A self-contained HTML dashboard with synthetic aggregate values.
- A conceptual architecture diagram with high-level schema composition.
- Short documentation on scope, limitations, and security.

[Open the synthetic demo dashboard](powerbi/dashboard-synthetic.html).

See the [detailed architecture](docs/architecture.md) and the [blank data dictionary template](docs/data-dictionary-template.md).

The dashboard is a demonstration, not a faithful copy of the enterprise report or a snapshot of production results. Its displayed rules are illustrative and are not approved business definitions.

## Conceptual architecture

```mermaid
flowchart LR
    S[Support sources] --> P[(PostgreSQL)]
    P --> N[Normalized layer]
    N --> A[Analytics layer]
    A --> B[Power BI]
```

## Limits of this version

- The package uses synthetic examples and aggregates; it contains no enterprise records or real customer, analyst, or organization names.
- Source SQL, detailed catalog, full DAX/M extracts, and PBIP/PBIX files are excluded.
- Metrics and dashboard values use synthetic aggregates only.
- Concurrency remains in development.
- The public scope is limited to the synthetic and conceptual materials in this repository. Displayed rules are illustrative and are not approved business definitions.

Read [`docs/security-and-scope.md`](docs/security-and-scope.md) and [`docs/technical-status.md`](docs/technical-status.md) before sharing.
