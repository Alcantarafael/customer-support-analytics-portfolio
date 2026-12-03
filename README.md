# Customer Support Analytics — Portfolio

[Português](README.pt-BR.md)

An analytics engineering project demonstrating the organization of support data and the presentation of operational indicators.

## What this portfolio contains

- A self-contained HTML dashboard with synthetic aggregate values.
- A conceptual architecture diagram with high-level schema composition.
- An inferred dependency map and a Power BI inventory summary.
- A synthetic fixture with a Power Query transformation, demonstration DAX measures, and a static validator.
- Documentation on synthetic validation, scope, limitations, and security.

[Open the synthetic demo dashboard](powerbi/dashboard-synthetic.html).

See the [detailed architecture](docs/architecture.md) and the [blank data dictionary template](docs/data-dictionary-template.md).
Also see the [dependency map](docs/dependencies.md), [Power BI inventory](docs/powerbi-inventory.md), and [synthetic validation](docs/synthetic-validation.md).
The transformation, demonstration measures, and fixture files are described in [powerbi/synthetic](powerbi/synthetic/README.md).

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
- The dashboard uses synthetic aggregates; the CSV and DAX/M examples use only the synthetic fixture.
- The four segmented measures corrected in the demo have not yet been recompiled in the DAX engine; documented results are independently calculated expectations.
- Concurrency remains in development.
- The public scope is limited to the synthetic and conceptual materials in this repository. Displayed rules are illustrative and are not approved business definitions.

Read [`docs/security-and-scope.md`](docs/security-and-scope.md) and [`docs/technical-status.md`](docs/technical-status.md) before sharing.
