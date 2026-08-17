# Solution Layout — Solution Folders and Per-Provider Persistence

Deep reference for `project-structure`, `clean-architecture`, `dotnet-init`,
`ef-core`, and `migrate`. Loaded on demand — do not inline this into SKILL.md.

## Solution Folders (Clean Architecture / DDD)

The `.slnx` solution groups projects into numbered folders that mirror the
dependency direction. The number prefix makes the direction readable at a
glance in Solution Explorer — a reviewer sees `4. Api` referencing `1. Domain`
and immediately knows which way the arrow points.

| Solution Folder     | Projects                        |
|---------------------|---------------------------------|
| `1. Domain`         | `[ProjectName].Domain`          |
| `2. Application`    | `[ProjectName].Application`     |
| `3. Infrastructure` | `[ProjectName].Infrastructure`  |
| `4. Api`            | `[ProjectName].Api`             |
| `5. Web`            | `[ProjectName].Web`             |

`3. Infrastructure` also holds one `[ProjectName].Persistence.[Provider]`
project per database engine (see below). `5. Web` is the Blazor/frontend host
and exists only if the solution has a UI.

Test projects keep their existing `tests/` placement and stay outside the
numbered scheme — the numbers encode runtime dependency direction, and tests
sit orthogonal to it.

### Creating the folders

`dotnet sln add --solution-folder` works on the `.slnx` format:

```bash
dotnet new sln -n MyApp --format slnx

dotnet sln MyApp.slnx add src/MyApp.Domain/MyApp.Domain.csproj                 --solution-folder "1. Domain"
dotnet sln MyApp.slnx add src/MyApp.Application/MyApp.Application.csproj       --solution-folder "2. Application"
dotnet sln MyApp.slnx add src/MyApp.Infrastructure/MyApp.Infrastructure.csproj --solution-folder "3. Infrastructure"
dotnet sln MyApp.slnx add src/MyApp.Persistence.SqlServer/MyApp.Persistence.SqlServer.csproj --solution-folder "3. Infrastructure"
dotnet sln MyApp.slnx add src/MyApp.Api/MyApp.Api.csproj                       --solution-folder "4. Api"
```

Resulting `.slnx`:

```xml
<Solution>
  <Folder Name="/1. Domain/">
    <Project Path="src/MyApp.Domain/MyApp.Domain.csproj" />
  </Folder>
  <Folder Name="/3. Infrastructure/">
    <Project Path="src/MyApp.Infrastructure/MyApp.Infrastructure.csproj" />
    <Project Path="src/MyApp.Persistence.SqlServer/MyApp.Persistence.SqlServer.csproj" />
  </Folder>
</Solution>
```

## Per-Provider Persistence Projects

When a solution supports more than one database engine, the provider-specific
code gets its own project per engine. EF Core cannot hold two providers'
migrations in one assembly — each provider generates different DDL for the same
model, so they need separate `Migrations/` folders, which means separate
assemblies.

```text
src/
  MyApp.Domain/                     # no references
  MyApp.Application/                # → Domain
  MyApp.Infrastructure/             # → Application. AppDbContext, IEntityTypeConfiguration<T>,
                                    #   external services. Provider-AGNOSTIC: no UseSqlServer,
                                    #   no provider package, no Migrations/
  MyApp.Persistence.SqlServer/      # → Infrastructure. Provider package + Migrations/ only
  MyApp.Persistence.Sqlite/         # → Infrastructure. Provider package + Migrations/ only
  MyApp.Api/                        # → Application (+ Persistence.* for DI wiring only)
```

A single-database solution keeps just `MyApp.Infrastructure` and configures the
provider there — do not split until a second engine is actually required.

### Provider registration

Each persistence project owns one registration extension. `MigrationsAssembly`
points EF Core at that project's own migrations:

```csharp
// MyApp.Persistence.SqlServer/DependencyInjection.cs
public static class SqlServerPersistence
{
    public static IServiceCollection AddSqlServerPersistence(
        this IServiceCollection services,
        string connectionString) =>
        services.AddDbContext<AppDbContext>(options =>
            options.UseSqlServer(connectionString, sql =>
                sql.MigrationsAssembly(typeof(SqlServerPersistence).Assembly.GetName().Name)));
}
```

The Api selects the provider from configuration — this is the one place that
knows every provider exists:

```csharp
// MyApp.Api/Program.cs
var provider = builder.Configuration["Database:Provider"] ?? "SqlServer";
var connectionString = builder.Configuration.GetConnectionString("Default")!;

builder.Services.AddPersistence(provider, connectionString);

// MyApp.Api/PersistenceRegistration.cs
internal static class PersistenceRegistration
{
    internal static IServiceCollection AddPersistence(
        this IServiceCollection services, string provider, string connectionString) =>
        provider switch
        {
            "SqlServer" => services.AddSqlServerPersistence(connectionString),
            "Sqlite" => services.AddSqlitePersistence(connectionString),
            _ => throw new InvalidOperationException($"Unsupported database provider '{provider}'.")
        };
}
```

### Central package management

Provider packages belong only to their own project. `Directory.Packages.props`
still pins every version centrally:

```xml
<!-- Directory.Packages.props -->
<PackageVersion Include="Microsoft.EntityFrameworkCore.SqlServer" Version="10.0.0" />
<PackageVersion Include="Microsoft.EntityFrameworkCore.Sqlite" Version="10.0.0" />
```

```xml
<!-- MyApp.Persistence.SqlServer.csproj — no Version attribute -->
<PackageReference Include="Microsoft.EntityFrameworkCore.SqlServer" />
```

### Migrations per provider

Every migration is generated once per provider, against that provider's project:

```bash
# SQL Server
dotnet ef migrations add AddOrderIndex \
  --project src/MyApp.Persistence.SqlServer \
  --startup-project src/MyApp.Api \
  -- --Database:Provider=SqlServer

# SQLite — same model change, its own migration
dotnet ef migrations add AddOrderIndex \
  --project src/MyApp.Persistence.Sqlite \
  --startup-project src/MyApp.Api \
  -- --Database:Provider=Sqlite
```

Arguments after `--` reach the startup project's configuration, so the design-time
provider matches the migrations project. Applying works the same way:

```bash
dotnet ef database update \
  --project src/MyApp.Persistence.SqlServer \
  --startup-project src/MyApp.Api \
  -- --Database:Provider=SqlServer
```

A model change that lands in only one provider's `Migrations/` folder is a bug —
the providers drift and the next deploy against the other engine fails.

## Anti-patterns

### Provider Packages Crammed Into One Infrastructure Project

```csharp
// BAD — MyApp.Infrastructure references both providers, one Migrations/ folder
services.AddDbContext<AppDbContext>(o => o.UseSqlServer(cs));   // and elsewhere UseSqlite(cs)
```

`dotnet ef migrations add` writes to whichever provider the design-time context
resolves, silently producing SQL Server DDL that SQLite cannot apply. Provider
specific column types (`nvarchar(max)`, `rowversion`) leak into the shared model,
and a SQLite-only deployment still ships the SQL Server driver.

```csharp
// GOOD — Infrastructure stays provider-agnostic
public sealed class AppDbContext(DbContextOptions<AppDbContext> options) : DbContext(options)
{
    public DbSet<Order> Orders => Set<Order>();
    protected override void OnModelCreating(ModelBuilder builder) =>
        builder.ApplyConfigurationsFromAssembly(typeof(AppDbContext).Assembly);
}

// GOOD — each provider project owns its package, its UseXxx, and its Migrations/
services.AddSqlServerPersistence(connectionString);
```

### Provider Types Referenced From Application or Domain

```csharp
// BAD — Application takes a dependency on a specific engine
using Microsoft.EntityFrameworkCore.SqlServer;
```

Only `Persistence.[Provider]` may reference a provider package. Application and
Domain depend on `IAppDbContext`; Infrastructure depends on EF Core Core only.
An engine reference above the Infrastructure layer defeats the split entirely.
