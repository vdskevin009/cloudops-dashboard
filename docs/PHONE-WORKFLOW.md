# CloudOps Dashboard on a phone

Open the [demo](https://vdskevin009.github.io/cloudops-dashboard/) in your phone browser and try the [failover walkthrough](../README.md#try-a-failover-in-30-seconds). Bookmark the page or use **Add to Home Screen** if available. Your simulation stays in that browser profile. A second device starts with its own state.

## Optional development setup

To work on the code from a phone, use a cloud environment with repository access. The [Codex Cloud guide](https://learn.chatgpt.com/docs/cloud) covers available environments and account access.

1. Connect GitHub and grant access to `vdskevin009/cloudops-dashboard` or your fork. If the repository is missing, check the selected repositories in the GitHub connection.
2. For a reusable Linux environment, set the install script to `bash scripts/setup.sh`. Setup needs access to Microsoft’s .NET downloads and NuGet. If the environment already has .NET, check that it supports the SDK in [global.json](../global.json).
3. If setup installs .NET under `$HOME/.dotnet`, add that directory to `PATH` for task commands or use `$HOME/.dotnet/dotnet` directly.
4. Open a cloud task with the repository selected. Adapt this sample request to your change.

> Read AGENTS.md and REQUIREMENTS.md. Implement [describe the change] on a feature branch. Preserve browser data, mobile usability and GitHub Pages support. Run the domain tests and Release publish. Open a pull request covering behavior, validation and limitations. Leave it open for review and keep the existing hosting setup.

## Review and deploy

1. Open the pull request in GitHub Mobile or your browser. Inspect the changed files and check that **Build, test and deploy / build** passed for the latest commit. Request revisions if needed.
2. For UI changes, check the affected controls on a small screen. The build job runs the domain tests and publishes Blazor. It leaves mobile interactions to the reviewer.
3. If you maintain the repository, use **Squash and merge** after review. Use GitHub in a browser if the app lacks the control.
4. Follow the run on `main` in [Actions](https://github.com/vdskevin009/cloudops-dashboard/actions/workflows/ci.yml). Once deployment succeeds, open the demo. If the previous version still appears, close all dashboard tabs and reopen it.

To redeploy the same code, select **Run workflow** on `main`. To undo a change, review and merge a revert pull request through the same checks.

The site and repository are public. Use synthetic examples and keep secrets, tokens and private records out of the source, issues, pull requests and prompts. The project uses GitHub Pages and standard GitHub-hosted runners. Optional cloud development uses your account’s own allowance.
