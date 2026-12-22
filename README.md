# CloudOps Dashboard

When is it safe to switch traffic back after an outage? CloudOps Dashboard lets you rehearse failover and recovery in a Blazor WebAssembly simulation. It runs in your browser with synthetic data and has no connection to Azure resources.

[Open the demo](https://vdskevin009.github.io/cloudops-dashboard/) · [Failover rules](src/Core/Operations.cs#L28-L35) · [Domain tests](tests/Core.Tests/Program.cs) · [CI runs](https://github.com/vdskevin009/cloudops-dashboard/actions/workflows/ci.yml)

## Try a failover in 30 seconds

On **Overview**, start with **Prod** active and the disaster recovery option **DR region healthy** checked.

1. Under **Service health / Prod**, select **Simulate failure** for one service.
2. Under **Practice a recovery**, clear **Replication is current**. The switch is blocked even though DR is healthy.
3. Check **Replication is current** again. Type `SWITCH`, leave the field and select **Switch simulated traffic**. **Active region** changes to **DR**.
4. The failed service now blocks the return to Prod. Select **Recover** for that service, then repeat the confirmation and switch back.

Open **Logs** to trace the failure, both switches and the recovery. In both directions, the [C# domain model](src/Core/Operations.cs) checks the **target** region’s health, replication status and confirmation independently of the button’s enabled state.

You can also take an incident from investigation through mitigation to resolution, simulate a rollout and inspect its version history, or toggle a feature flag and find the change in the audit log.

## Run locally

Install the [.NET 11 SDK](https://dotnet.microsoft.com/en-us/download/dotnet/11.0) version `11.0.101` pinned in [global.json](global.json). The [Blazor project](src/Web/Web.csproj) uses ASP.NET Core packages `11.0.1`. Test SDK and ASP.NET package updates together.

```sh
dotnet run --project src/Web
```

Stop the development server or use another terminal to run the checks and publish the static site.

```sh
dotnet run --project tests/Core.Tests -c Release
dotnet publish src/Web -c Release -o artifacts/site
```

The domain tests use a dependency-free executable harness. Run it with `dotnet run`. A failed assertion returns a nonzero exit code.

## Code and deployment

- [Operations.cs](src/Core/Operations.cs) holds the service state, recovery checks and history limits.
- [Dashboard.razor](src/Web/Dashboard.razor) connects the controls to those rules and saves the simulation in browser storage.
- [Architecture](docs/ARCHITECTURE.md) covers persistence, testing and potential integrations.
- [Linux setup](scripts/setup.sh) restores the projects for development. The [mobile guide](docs/PHONE-WORKFLOW.md) covers testing and contributing from a phone.

GitHub Pages serves the static site without an application server, database or paid API. Set **Settings → Pages → Source** to **GitHub Actions**. The [workflow](.github/workflows/ci.yml) runs the domain tests on pull requests and publishes the Blazor build with the `/cloudops-dashboard/` base path so offline asset hashes match the deployed files.

Merge a reviewed feature branch into `main` to run the checks and deploy. To redeploy, choose **Actions → Build, test and deploy → Run workflow** on `main`. To roll back a change, open and merge a revert pull request.

## Limits

- Health checks, incidents, deployments and traffic switches affect only the simulation. The app keeps the latest 200 log entries and 50 deployments.
- Other apps on the same `github.io` origin can access browser storage. Use synthetic data and keep sensitive production details out of the demo.
- The app uses no analytics or third-party scripts. After the first successful load, it caches static assets for offline use. Close all dashboard tabs and reopen the site to activate a waiting update.

Future ideas include read-only OpenTelemetry data, deployment metadata, environment-specific flags, incident timelines and an infrastructure-as-code example.
