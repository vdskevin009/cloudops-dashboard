#!/usr/bin/env bash
set -euo pipefail
sdk_version="11.0.101"
export PATH="$HOME/.dotnet:$PATH"
if [[ "$(dotnet --version 2>/dev/null || true)" != "$sdk_version" ]]; then
 curl -fsSL https://dot.net/v1/dotnet-install.sh -o /tmp/dotnet-install.sh
 bash /tmp/dotnet-install.sh --version "$sdk_version" --install-dir "$HOME/.dotnet"
fi
dotnet restore src/Web/Web.csproj
dotnet restore tests/Core.Tests/Core.Tests.csproj
