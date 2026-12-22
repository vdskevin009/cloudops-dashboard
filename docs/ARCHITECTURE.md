# Architecture

## Decision

Blazor WebAssembly runs the C# domain model in the browser using .NET 11. GitHub Pages serves the static files. The simulation works without a cloud account or credentials.

## Components

[`Operations`](../src/Core/Operations.cs) holds the simulation state. `CanSwitch` checks the target region’s health and replication status. `Switch` checks those conditions again and requires the exact text `SWITCH`. Real monitoring should be a separate read-only backend collector, with credentials in server-side secret storage. Any future real failover adapter needs independent permissions, approval gates, idempotency and rollback.

Browser UI → C# domain → browser storage. Users can export the audit log as a JSON file from the **Logs** tab. Domain code has no network dependencies.

## Privacy and persistence

All metrics, checks, deployments, environments and switches are simulated. No real service is monitored or modified. Logs are limited to 200 entries and deployment history to 50.

Local storage is best-effort, subject to quotas and browser deletion. Errors surface in the UI. App-specific storage keys and cache prefixes avoid accidental collisions, but all apps on one github.io origin can access the same origin storage. Future sensitive data requires an authenticated backend and server-side authorization.

## Testing

The executable harness tests domain boundaries and known scenarios. Release publish verifies Razor compilation, trimming and static assets. The [workflow](../.github/workflows/ci.yml) runs both steps on pull requests and reserves deployment for `main`. For a manual browser check, follow the [failover walkthrough](../README.md#try-a-failover-in-30-seconds).

## Deployment

GitHub Actions builds a versioned Pages artifact. A separate job uses pages:write and id-token:write only after build success. Main deploys through the github-pages environment. Pull requests get read-only permissions. Review and test SDK and ASP.NET package updates together.

## Roadmap

1. Read-only OpenTelemetry and health ingestion
2. Real deployment metadata
3. Environment-scoped flags
4. Incident timelines
5. Infrastructure-as-code demo

Paid hosting or external AI calls require prior maintainer approval.
