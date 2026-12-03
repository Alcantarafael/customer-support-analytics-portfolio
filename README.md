# Customer Support Analytics — Portfolio

[Português](README.pt-BR.md)

An analytics engineering project demonstrating the organization of support data and the presentation of operational indicators.

## What this portfolio contains

- Self-contained Portuguese and English HTML dashboards with synthetic aggregate values.
- A conceptual architecture diagram with high-level schema composition.
- An inferred dependency map and a Power BI inventory summary.
- A catalog of metric labels visible in screenshots, with interpretation limits.
- A summary of project insights, dashboard suggestions, and next steps.
- A synthetic fixture with a Power Query transformation, demonstration DAX measures, and a static validator.
- Documentation on synthetic validation, scope, limitations, and security.

[Open the synthetic demo dashboard in English](powerbi/dashboard-synthetic.en.html) ([Português](powerbi/dashboard-synthetic.html)).

See the [detailed architecture](docs/architecture.md) and the [blank data dictionary template](docs/data-dictionary-template.md).
Also see the [dependency map](docs/dependencies.md), [Power BI inventory](docs/powerbi-inventory.md), and [synthetic validation](docs/synthetic-validation.md).
See the [metric catalog](docs/metric-catalog.md) and [project insights and roadmap](docs/project-insights-and-roadmap.md).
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
- The four segmented measures corrected in the demo were compiled and evaluated in Power BI Desktop using only the synthetic fixture; by-type results matched the independent arithmetic. The local PBIX file is not part of this release.
- Concurrency was not completed before the company closed.
- The public scope is limited to the synthetic and conceptual materials in this repository. Displayed rules are illustrative and are not approved business definitions.

Read [`docs/security-and-scope.md`](docs/security-and-scope.md) and [`docs/technical-status.md`](docs/technical-status.md) before sharing.

