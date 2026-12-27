# HiTechCloud Licensing (ELMS) — .NET SDK

NuGet package: `HiTechCloud.Licensing` (.NET 8).

```csharp
using HiTechCloud.Licensing;

var client = new LicensingClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_LICENSING_KEY"), ApiSecret = Environment.GetEnvironmentVariable("HITECHCLOUD_LICENSING_SECRET") });
```

Build and test: `dotnet test tests/HiTechCloud.Licensing.Tests`. See the repository [README](../README.md) for the full guide.
