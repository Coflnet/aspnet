# aspnet

Base image for Coflnet's .NET 10 services: Microsoft's `aspnet:10.0-noble` with current Ubuntu patches, a non-root user and the settings all services share.

```dockerfile
FROM ghcr.io/coflnet/aspnet:10.0-noble@sha256:<digest>
COPY --from=build --chown=$APP_UID:$APP_UID /app .
ENTRYPOINT ["dotnet", "MyService.dll", "--hostBuilder:reloadConfigOnChange=false"]
```

- **Included:** working directory `/app`, port 8000, user `$APP_UID` (1654), `HOME` and `TMPDIR` in `/tmp`, .NET diagnostics off.
- **Diagnostics needed** (dotnet-monitor, dumps): set `DOTNET_EnableDiagnostics=1` and `COMPlus_EnableDiagnostics=1` in the service.
- **Extra packages:** switch to `USER root`, install them, then back to `USER $APP_UID`.

It is built, tested and scanned every day, but only published when a package, the runtime or a setting changed. A manual run always publishes. Renovate then updates every service that uses the image and the shared preset.

Services that need neither a shell nor extra packages can use Microsoft's smaller `10.0-noble-chiseled-extra` instead.
