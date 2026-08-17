<p align="center">
  <h1 align="center">dotnet-claude-kit</h1>
  <p align="center">
    <strong>Claude Code expert na .NET vývoj.</strong>
    <br />
    48 skills &bull; 10 specializovaných agentů &bull; 16 slash příkazů &bull; 10 pravidel &bull; 6 šablon projektů &bull; 20 MCP nástrojů &bull; automatizační hooky
    <br />
    Vytvořeno pro .NET 10 / C# 14. S povědomím o architektuře. Efektivní na tokeny.
  </p>
</p>

<p align="center">
  <a href="https://codewithmukesh.com/blog/dotnet-claude-kit-guide/"><strong>📖 Kompletní průvodce</strong></a> &bull;
  <a href="#instalace">Instalace</a> &bull;
  <a href="#čím-je-to-10x-lepší">10x funkce</a> &bull;
  <a href="#slash-příkazy-16">Příkazy</a> &bull;
  <a href="#knowledge-skills-31">Skills</a> &bull;
  <a href="#agenti-10">Agenti</a> &bull;
  <a href="#pravidla-10">Pravidla</a> &bull;
  <a href="#šablony-6">Šablony</a> &bull;
  <a href="#roslyn-mcp-server">MCP Server</a> &bull;
  <a href="#dokumentace">Dokumentace</a>
</p>

---

> ### 📖 Jste tu poprvé? Začněte průvodcem
>
> **[How I Use dotnet-claude-kit: Making Claude Code Write Senior-Level .NET →](https://codewithmukesh.com/blog/dotnet-claude-kit-guide/)**
>
> Kompletní návod: instalace a aktualizace pluginu, co se stane při první relaci, každodenní workflow vývoje funkcí, jak Roslyn MCP server šetří tokeny, které příkazy udržují kódovou základnu zdravou, plus FAQ a řešení problémů.
>
> *Toto README je referenční příručka. Průvodce ukazuje, jak kit skutečně používat.*

## Problém

Claude Code je silný nástroj, ale bez dalšího nastavení nezná **vaše** .NET konvence. Generuje `DateTime.Now` místo `TimeProvider`. Obaluje EF Core do zbytečných repository abstrakcí. Zvolí architekturu, aniž by se zeptal na vaši doménu. Čte celé zdrojové soubory, když by Roslyn dotaz stál 10x méně tokenů.

**dotnet-claude-kit tohle všechno řeší.**

## Co to je

Vrstva znalostí a akcí mezi Claude Code a .NET projektem. Stačí jediný `CLAUDE.md` v repo projektu a Claude okamžitě ví:

- Která architektura vyhovuje projektu (VSA, Clean Architecture, DDD, Modular Monolith)
- Jak psát moderní C# 14 s primárními konstruktory, výrazy kolekcí a záznamy (records)
- Jak vytvářet minimal APIs s `IEndpointGroup` auto-discovery, `TypedResults` a správnými OpenAPI metadaty
- Jak používat EF Core bez repository obalů, s kompilovanými dotazy a interceptory
- Jak testovat pomocí `WebApplicationFactory` + `Testcontainers` místo in-memory fakeů
- Jak procházet kódovou základnu přes sémantickou analýzu Roslyn místo drahého čtení souborů
- **Jak scaffoldovat kompletní funkce, spouštět kontroly zdraví projektu, reviewovat PR a vynucovat konvence**

**Žádná konfigurace. Žádní průvodci nastavením. Stačí zkopírovat jeden soubor a jet.**

## Čím je to 10x lepší

Nástroj přidává **akční vrstvu** nad znalostní vrstvu — Claude nejen zná správné vzory, ale aktivně je aplikuje a vynucuje:

| Schopnost | Co dělá |
|-----------|---------|
| **Chirurgická analýza kódu** | 20 MCP nástrojů poháněných Roslynem s garantovaně omezenými odpověďmi. `get_symbol_source` přečte JEDNO tělo metody místo celého souboru. `get_file_outline` ukáže, co v souboru je, ještě před čtením. Každý nástroj vracející seznam má strop s `TotalFound` — žádný nástroj nemůže vyčerpat kontextové okno. |
| **Vynucování architektury** | `/arch-check` ověří, že kód stále odpovídá deklarované architektuře (VSA, Clean, DDD, Modular Monolith): směr závislostí, porušení vrstev, úniky modulů, cykly — s důkazy file:line a opravami. |
| **Zdraví závislostí** | `/outdated` hlásí zastaralé balíčky, CVE a pasti komerčních licencí (MediatR 13+, MassTransit 9+, FluentAssertions 8+, AutoMapper 15+), než nevinný update-all změní vaši právní pozici. |
| **Bezpečnostní mapování** | `get_endpoint_map` inventarizuje každou routu s jejím auth stavem (`authorized`/`anonymous`/`unmarked`) jedním tokenově levným voláním — `/security-scan` tam začíná každý auth audit. |
| **DI rentgen** | `get_di_registrations` zmapuje každou registraci služby s lifetimes, detekcí duplicit a riziky captive dependencies (singleton držící scoped). |
| **Agenti, kteří se učí** | Specializovaní agenti nesou `memory: project` — code reviewer, architekt a security auditor se učí vaše konvence napříč relacemi místo jejich znovuobjevování. Reviewer je nástrojově vynucený read-only; úklidový agent pracuje v izolovaném worktree. |
| **Scaffolding** | Jeden příkaz → kompletní funkce s Result patternem, validací, OpenAPI metadaty, stránkováním, CancellationToken a testy. Vynucený 9bodový checklist. Všechny 4 architektury. |
| **Kontrola zdraví** | Automatizovaná analýza kódové základny pomocí MCP nástrojů: sken anti-vzorů, diagnostika, detekce mrtvého kódu, pokrytí testy → hodnocení známkami. |
| **PR Review** | Vícerozměrné code review: anti-vzory, diagnostika, změny API rozhraní, dopadový rozsah, soulad s architekturou, pokrytí testy. |
| **Učení konvencí** | Detekuje vzory specifické pro projekt (pojmenování, struktura, modifikátory) a vynucuje je v novém kódu. Přizpůsobuje se vaší kódové základně. |
| **Aktivní hooky** | Automatizované skripty kvality — formátování při editaci, ochrana před destruktivními příkazy, restore při změně .csproj — testované na Windows a Linuxu v CI. |
| **Vždy aktuální** | Každé doporučení balíčku ověřené proti NuGet s varováním před licenčními pastmi a sledování .NET 11 preview, aby pokyny nezastarávaly. |

## Proč dotnet-claude-kit?

| Metrika | Bez kitu | S kitem | Dopad |
|---------|----------|---------|-------|
| **Rozhodování o architektuře** | Claude volí náhodně | Ptá se, doporučuje s odůvodněním | Správná architektura od prvního dne |
| **Kvalita kódu** | Generický C#, zastaralé vzory | Moderní C# 14 s idiomatickým .NET 10 | Nulové revizní cykly typu „oprav tento vzor" |
| **Navigace v kódu** | Čte celé soubory (500–2000+ tokenů každý) | Roslyn MCP dotazy (30–150 tokenů každý) | **~10x úspora tokenů** při průzkumu |
| **Generované anti-vzory** | `DateTime.Now`, repository nad EF, `new HttpClient()` | `TimeProvider`, přímý DbContext, `IHttpClientFactory` | Produkční kvalita na první generování |
| **Přístup k testování** | In-memory faky, mockování všeho | `WebApplicationFactory` + `Testcontainers` | Testy, které chytí skutečné chyby |
| **Odolnost v produkci** | Žádné retry, žádné circuit breakery | Polly v8 pipelines s telemetrií | Automatické zvládání přechodných selhání |

**Výsledek**: Méně času na review a opravování výstupu Claude. Více času na dodávání funkcí.

## Instalace

> Dáváte přednost komentovanému návodu se screenshoty a řešením problémů? Přečtěte si **[kompletní průvodce instalací a používáním](https://codewithmukesh.com/blog/dotnet-claude-kit-guide/)**.

### Instalace pluginu (doporučeno)

Nainstalujte jako Claude Code plugin — všech 48 skills (včetně 16 slash-command workflow), 10 agentů, 10 pravidel, hooky a MCP konfigurace se aktivují globálně. Nic se nikam nekopíruje:

```bash
# V terminálu — nainstalovat Roslyn MCP server
dotnet tool install -g CWM.RoslynNavigator
```

> **macOS/Linux**: Pokud server selže s hláškou „No .NET SDKs were found", nastavte `DOTNET_ROOT` na kořen instalace .NET (např. `/usr/local/share/dotnet`). Viz [průvodce řešením problémů MCP serveru](https://github.com/codewithmukesh/dotnet-claude-kit/blob/main/mcp/CWM.RoslynNavigator/README.md#troubleshooting).

Poté uvnitř Claude Code relace:

**Pro lokální vývoj/testování** (načítá přímo z disku, bez instalace):

```bash
claude --plugin-dir /path/to/dotnet-claude-kit
```

### Nastavení pro konkrétní projekt

Začátek projektu:

```bash
/dotnet-init
```

**Existující projekt?** Detekuje  solution, prohledá .csproj SDK, přečte tech stack z konfigurace, položí otázky o architektuře a vygeneruje přizpůsobený `CLAUDE.md`.

**Nový projekt od nuly?** Zeptá se na typ projektu a vytvoří celou strukturu solution (`dotnet new sln`, projekty, `Directory.Build.props`, složky `src/` a `tests/`), poté vygeneruje `CLAUDE.md`. Příkaz `/scaffold` je další krok pro přidání první funkce.

Není potřeba ruční kopírování šablon.

<details>
<summary><strong>Ruční kopírování šablony (alternativa)</strong></summary>

Pro ruční nastavení stačí zkopírovat šablonu odpovídající typu projektu:

```bash
cp templates/web-api/CLAUDE.md ./CLAUDE.md           # REST API
cp templates/modular-monolith/CLAUDE.md ./CLAUDE.md   # Multi-modulový systém
cp templates/blazor-app/CLAUDE.md ./CLAUDE.md          # Blazor aplikace
cp templates/worker-service/CLAUDE.md ./CLAUDE.md      # Background workers
cp templates/class-library/CLAUDE.md ./CLAUDE.md       # NuGet balíčky
```

Nahradit `[ProjectName]`, aktualizovat tech stack, vybrat architekturu.

</details>

Po spuštění Claude Code — 48 skills, 10 agentů a 20 MCP nástrojů se aktivuje automaticky. V .NET projektu navíc `SessionStart` hook sám zpřístupní 10 pravidel; kopírovat je nikam nemusíte.

To je vše. Claude nyní píše .NET kód tak, jak by to dělal zkušený .NET inženýr.

<details>
<summary><strong>Ruční instalace (alternativa)</strong></summary>

Pokud preferujete naklonovat repozitář a propojit vše ručně ta, že se:

```bash
# 1. Nainstaluje MCP server globálně
dotnet tool install -g CWM.RoslynNavigator

# 2. Zaregistruje v Claude Code na úrovni uživatele (dostupný ve VŠECH projektech)
claude mcp add --scope user cwm-roslyn-navigator -- cwm-roslyn-navigator --solution ${workspaceFolder}

# 3. Naklonuje kit
git clone https://github.com/codewithmukesh/dotnet-claude-kit.git

# 4. Načte jako lokální plugin (nebo zkopíruje šablona ručně)
claude --plugin-dir ./dotnet-claude-kit
```

</details>

## Co to přinese

### Před dotnet-claude-kit

```csharp
// Claude vygeneruje toto
public class OrderService
{
    private readonly IOrderRepository _repo;  // zbytečná abstrakce nad EF Core

    public async Task<Order> CreateOrder(CreateOrderDto dto)
    {
        var order = new Order();
        order.CreatedAt = DateTime.Now;  // špatně — použijte TimeProvider
        order.Items = dto.Items.ToList();
        await _repo.AddAsync(order);
        return order;  // únik doménové entity do API
    }
}
```

### Po dotnet-claude-kit

```csharp
// Claude vygeneruje toto
public static class CreateOrder
{
    public record Command(string CustomerId, List<OrderItemDto> Items) : IRequest<Result<Response>>;
    public record Response(Guid Id, decimal Total, DateTimeOffset CreatedAt);

    internal sealed class Handler(AppDbContext db, TimeProvider clock)
        : IRequestHandler<Command, Result<Response>>
    {
        public async Task<Result<Response>> Handle(Command request, CancellationToken ct)
        {
            var order = Order.Create(request.CustomerId, request.Items, clock.GetUtcNow());
            db.Orders.Add(order);
            await db.SaveChangesAsync(ct);
            return Result.Success(new Response(order.Id, order.Total, order.CreatedAt));
        }
    }
}
```

```csharp
// Každá skupina endpointů je auto-discovered — Program.cs se nikdy nemění
public sealed class OrderEndpoints : IEndpointGroup
{
    public void Map(IEndpointRouteBuilder app)
    {
        var group = app.MapGroup("/api/orders").WithTags("Orders");
        group.MapPost("/", CreateOrderHandler)
            .WithName("CreateOrder").Produces<CreateOrder.Response>(201)
            .ProducesValidationProblem()
            .AddEndpointFilter<ValidationFilter<CreateOrder.Command>>();
    }
}
```

**Result pattern. FluentValidation s endpoint filtry. IEndpointGroup auto-discovery. TypedResults s OpenAPI metadaty. CancellationToken všude. Zapečetěné handlery. TimeProvider injekce. DbContext přímo.** Každý vzor pochází ze skills v tomto kitu.

---

## Slash příkazy (16)

Zkratkové workflow, které orchestrují skills a agenty. Zadejte příkaz a Claude se postará o zbytek. Jsou to workflow skills — každá se nachází v `skills/<name>/SKILL.md`, automaticky registruje své `/name` a nese svou metodiku přímo v sobě (žádné samostatné znalostní dvojče k načtení).

| Příkaz | Účel | Spolupracuje s |
|--------|------|----------------|
| `/dotnet-init` | Nastavení projektu (existující nebo nový) — detekuje nebo scaffolduje, poté generuje CLAUDE.md | project-setup skill, dotnet-architect agent |
| `/spec` | Neúnavné dotazování, dokud se člověk + AI neshodnou na uložené specifikaci (`docs/specs/`) | navazuje /plan a /tdd |
| `/plan` | Plánování s povědomím o architektuře — využívá schválené specifikace | architecture-advisor skill, dotnet-architect agent |
| `/verify` | 7fázová verifikace: build → analyzátory → anti-vzory → testy → bezpečnost → formátování → diff | — |
| `/tdd` | Red-green-refactor s xUnit + Testcontainers | testing skill, test-engineer agent |
| `/scaffold` | Scaffolding funkcí s povědomím o architektuře (všechny 4 architektury, šablony pro každou architekturu) | dotnet-architect agent |
| `/code-review` | Code review poháněné MCP, prioritizované podle blast radius | code-reviewer agent |
| `/build-fix` | Omezené smyčky oprav buildu a testů s detekcí pokroku | build-error-resolver agent |
| `/checkpoint` | Uložení uprostřed relace: commit + stručná poznámka k předání | — |
| `/security-scan` | OWASP + secrets + audit zranitelných závislostí | security-auditor agent |
| `/migrate` | Migrace EF Core schématu, verze .NET a NuGet balíčků s rollbackem | ef-core-specialist agent |
| `/health-check` | Hodnocení zdraví projektu písmennými známkami (A–F) | code-reviewer agent |
| `/de-sloppify` | Systematický úklid: formátování → mrtvý kód → analyzátory → sealed | refactor-cleaner agent |
| `/wrap-up` | Životní cyklus předání relace: rituál ukončení + načtení na začátku relace | instinct-system skill |
| `/outdated` | Zdraví závislostí: zastaralé balíčky, CVE a pasti komerčních licencí | get_nuget_packages MCP nástroj |
| `/arch-check` | Soulad s architekturou: směr závislostí, porušení vrstev, úniky modulů | get_project_graph MCP nástroj |

Operace s instinkty (status, export, import) jsou režimy dovednosti [instinct-system](skills/instinct-system/SKILL.md) — řekněte „show instincts", „export instincts" nebo „import instincts".

## Pravidla (10)

Konvence, které se aplikují na každou interakci. Plugin nemůže pravidla načíst přímo — `CLAUDE.md` v kořeni pluginu se jako kontext projektu nečte a `plugin.json` pro ně pole nemá. Kit to řeší hookem `session-start-rules.sh`: v .NET projektu vypíše na začátku session ukazatel na pravidla i jejich cestu, jinde mlčí. Žádné kopírování.

Pokud pravidla chcete verzovaná ve svém repu (aby je měli i kolegové bez pluginu), zkopírujte je do `.claude/rules/` — Claude Code je odtud načte vždy.

| Pravidlo | Vynucuje |
|----------|----------|
| [coding-style](.claude/rules/coding-style.md) | Konvence C# 14, file-scoped namespaces, primární konstruktory, sealed, records |
| [architecture](.claude/rules/architecture.md) | Ptát se před doporučením, žádný repository nad EF, feature složky, směr závislostí, číslované solution folders, Persistence projekt na databázový engine |
| [security](.claude/rules/security.md) | Žádná natvrdo zapsaná tajemství, parametrizované dotazy, explicitní autorizace, HTTPS |
| [testing](.claude/rules/testing.md) | Integrace na prvním místě, WebApplicationFactory + Testcontainers, AAA vzor |
| [performance](.claude/rules/performance.md) | Propagace CancellationToken, TimeProvider, IHttpClientFactory, HybridCache |
| [error-handling](.claude/rules/error-handling.md) | Result pattern, ProblemDetails, žádný široký catch, validace na hranicích |
| [git-workflow](.claude/rules/git-workflow.md) | Conventional commits, atomické commity, nikdy force-push na main |
| [agents](.claude/rules/agents.md) | MCP-first, směrování subagentů, pořadí načítání skills |
| [hooks](.claude/rules/hooks.md) | Automatické přijímání formátování, nikdy přeskakovat pre-commit hooky |
| [packages](.claude/rules/packages.md) | Vždy používat nejnovější stabilní verze NuGet, nikdy se spoléhat na verze z trénovacích dat |

## Knowledge Skills (31)

Soubory s referenčním kódem, které učí Claude osvědčené postupy .NET. Každý skill má méně než 400 řádků s konkrétními příklady kódu, anti-vzory (porovnání ŠPATNĚ/DOBŘE) a rozhodovacími průvodci. (Zbylých 16 ze 48 skills jsou workflow orchestrátory zdokumentované v sekci [Slash příkazy](#slash-příkazy-16).)

| Kategorie | Skills | Co se Claude naučí |
|-----------|--------|--------------------|
| **Architektura** | [architecture-advisor](skills/architecture-advisor/SKILL.md), [vertical-slice](skills/vertical-slice/SKILL.md), [clean-architecture](skills/clean-architecture/SKILL.md), [ddd](skills/ddd/SKILL.md), [project-structure](skills/project-structure/SKILL.md) | Ptát se před doporučením. VSA pro CRUD, CA pro střední složitost, DDD pro bohaté domény, Modular Monolith pro bounded contexts. |
| **Jádro jazyka** | [modern-csharp](skills/modern-csharp/SKILL.md) | Primární konstruktory, výrazy kolekcí, klíčové slovo `field`, records, pattern matching, spans |
| **Web / API** | [minimal-api](skills/minimal-api/SKILL.md), [api-versioning](skills/api-versioning/SKILL.md), [authentication](skills/authentication/SKILL.md), [openapi](skills/openapi/SKILL.md), [scalar](skills/scalar/SKILL.md), [httpclient-factory](skills/httpclient-factory/SKILL.md), [k2-open-api](skills/k2-open-api/SKILL.md) | `MapGroup`, `TypedResults`, endpoint filtry, JWT/OIDC, Asp.Versioning, vestavěné OpenAPI, typované HTTP klienty, duální OpenAPI pro Nintex K2 |
| **Data** | [ef-core](skills/ef-core/SKILL.md) | Žádné repository obaly. Kompilované dotazy, interceptory, `ExecuteUpdateAsync`, value convertery |
| **Odolnost** | [error-handling](skills/error-handling/SKILL.md), [resilience](skills/resilience/SKILL.md), [caching](skills/caching/SKILL.md), [messaging](skills/messaging/SKILL.md) | Result pattern, Polly v8 pipelines, `HybridCache`, Wolverine/MassTransit, outbox, ságy |
| **Pozorovatelnost** | [logging](skills/logging/SKILL.md), [serilog](skills/serilog/SKILL.md), [opentelemetry](skills/opentelemetry/SKILL.md) | Health checks a korelační ID, Serilog strukturované logování, OpenTelemetry traces a metriky |
| **Testování** | [testing](skills/testing/SKILL.md) | xUnit v3, `WebApplicationFactory`, `Testcontainers`, Verify snapshoty |
| **DevOps** | [docker](skills/docker/SKILL.md), [container-publish](skills/container-publish/SKILL.md), [ci-cd](skills/ci-cd/SKILL.md), [aspire](skills/aspire/SKILL.md) | Multi-stage buildy, SDK publishing bez Dockerfile, GitHub Actions, .NET Aspire orchestrace |
| **Průřezové** | [dependency-injection](skills/dependency-injection/SKILL.md), [configuration](skills/configuration/SKILL.md) | Keyed services, Options pattern, správa tajemství |
| **Nastavení projektu** | [project-setup](skills/project-setup/SKILL.md), [convention-learner](skills/convention-learner/SKILL.md) | Scaffolding solution, detekce a vynucování konvencí |
| **Workflow a učení** | [workflow-mastery](skills/workflow-mastery/SKILL.md), [instinct-system](skills/instinct-system/SKILL.md) | Paralelní worktrees, strategie plan mode, vzory subagentů, kontextová disciplína; instinkty se skóre spolehlivosti, zachycení korekcí, log objevů |

## Agenti (10)

Specializovaní agenti, na které Claude automaticky směruje dotazy. Každý agent načítá správné skills, používá MCP nástroje pro kontext a zná své hranice.

| Agent | Kdy se aktivuje | Co dělá |
|-------|-----------------|---------|
| [dotnet-architect](agents/dotnet-architect.md) | „nastav projekt", „architektura", „scaffold funkce", „init projekt" | Spouští dotazník architektury, scaffolduje funkce, inicializuje projekty |
| [api-designer](agents/api-designer.md) | „vytvoř endpoint", „OpenAPI", „verzování" | Navrhuje minimal API endpointy se správnými metadaty, verzováním a autorizací |
| [ef-core-specialist](agents/ef-core-specialist.md) | „databáze", „migrace", „dotaz", „DbContext" | Optimalizuje dotazy, konfiguruje entity, bezpečně spravuje migrace |
| [test-engineer](agents/test-engineer.md) | „napiš testy", „testovací strategie", „pokrytí" | Integrace na prvním místě s reálnými databázemi přes Testcontainers |
| [security-auditor](agents/security-auditor.md) | „bezpečnost", „autentizace", „JWT" | OWASP top 10, konfigurace autorizace, správa tajemství |
| [performance-analyst](agents/performance-analyst.md) | „výkon", „benchmark", „cachování" | Identifikuje horká místa, konfiguruje HybridCache, optimalizace async |
| [devops-engineer](agents/devops-engineer.md) | „Docker", „CI/CD", „Aspire", „nasazení" | Multi-stage Dockerfiles, GitHub Actions pipelines, Aspire orchestrace |
| [code-reviewer](agents/code-reviewer.md) | „zkontroluj kód", „PR review", „kontrola zdraví", „konvence" | MCP-řízené vícerozměrné review, detekce a vynucování konvencí |
| [build-error-resolver](agents/build-error-resolver.md) | „oprav build", „chyby buildu", „nekompiluje se" | Autonomní smyčka opravy buildu: parsování chyb → kategorizace → oprava → rebuild |
| [refactor-cleaner](agents/refactor-cleaner.md) | „uklidit", „mrtvý kód", „de-sloppify" | Systematický úklid: odstranění mrtvého kódu, formátování, sealed, CancellationToken |

## Šablony (6)

Připravené `CLAUDE.md` soubory, které konfigurují Claude pro konkrétní typy projektů. Zkopírujte jeden soubor, nahraďte zástupné texty, hotovo.

| Šablona | Pro | Zahrnuje |
|---------|-----|----------|
| [web-api](templates/web-api/) | REST API, mikroservisy | Možnosti architektury (VSA/CA/DDD), minimal APIs, EF Core, testování |
| [modular-monolith](templates/modular-monolith/) | Multi-modulové systémy | Hranice modulů, per-modul DbContext, Wolverine/MassTransit integrační události |
| [blazor-app](templates/blazor-app/) | Blazor Server / WASM / Auto | Organizace komponent, strategie render mode, bUnit testování |
| [blazor-ui](templates/blazor-ui/) | Blazor UI nad existujícím API | Režimy integrace prezentační vrstvy, sdílené kontrakty, typovaní klienti |
| [worker-service](templates/worker-service/) | Background zpracování | Vzory BackgroundService, Wolverine/MassTransit consumery, správná cancellation |
| [class-library](templates/class-library/) | NuGet balíčky, sdílené knihovny | Design veřejného API, XML dokumentace, sémantické verzování, SourceLink |

## Roslyn MCP Server

Tokenově efektivní navigace kódovou základnou přes sémantickou analýzu Roslyn. Místo toho, aby Claude četl celé zdrojové soubory (500–2000+ tokenů každý), dotazuje MCP server přesně na to, co potřebuje (30–150 tokenů).

| Nástroj | Co dělá | Nahrazuje |
|---------|---------|-----------|
| `find_symbol` | Lokalizace definic typů/metod | Grep/Glob přes všechny .cs soubory |
| `find_references` | Nalezení všech použití symbolu | Grep názvu typu |
| `find_implementations` | Nalezení implementátorů rozhraní | Hledání `: IInterface` |
| `find_callers` | Nalezení všech metod volajících metodu | Ruční grep názvu metody |
| `find_overrides` | Nalezení přepsání virtual/abstract metod | Hledání klíčového slova `override` |
| `get_type_hierarchy` | Řetězec dědičnosti + rozhraní | Čtení více souborů |
| `get_project_graph` | Strom závislostí solution | Ruční parsování .csproj souborů |
| `get_public_api` | Veřejné API bez celého souboru | Čtení celých zdrojových souborů |
| `get_symbol_detail` | Plná signatura, parametry, XML dokumentace | Čtení celých zdrojových souborů |
| `get_diagnostics` | Varování/chyby kompilátoru | Spuštění `dotnet build` a parsování |
| `detect_antipatterns` | 10 pravidel .NET anti-vzorů | Ruční code review |
| `find_dead_code` | Nepoužívané typy, metody, vlastnosti | Ruční kontrola všech souborů |
| `detect_circular_dependencies` | Cykly na úrovni projektů a typů | Ruční trasování referencí |
| `get_dependency_graph` | Vizualizace řetězce volání metod | Čtení více souborů a trasování |
| `get_test_coverage_map` | Heuristické mapování pokrytí testy | Ruční hledání testových souborů |
| `get_symbol_source` | Přesný zdroj JEDNOHO členu (omezený, se stropem) | Čtení celého souboru kvůli jedné metodě |
| `get_file_outline` | Kostra typů/členů souboru, bez těl | Čtení souboru kvůli zjištění obsahu |
| `get_nuget_packages` | Inventář PackageReference s podporou CPM | Ruční parsování csproj/props souborů |
| `get_endpoint_map` | Inventář rout s auth stavem každého endpointu | Ruční grep Map*/controllerů |
| `get_di_registrations` | DI mapa: lifetimes, duplicity, captive rizika | Čtení Program.cs a extension metod |

MCP server se spouští automaticky přes `.mcp.json`. Není potřeba ruční nastavení.

Zdrojový kód serveru žije v upstream repozitáři — viz [CWM.RoslynNavigator README](https://github.com/codewithmukesh/dotnet-claude-kit/blob/main/mcp/CWM.RoslynNavigator/README.md) pro podrobnosti (tento fork instaluje server jako globální dotnet tool `CWM.RoslynNavigator`).

## Znalostní báze

Živé referenční dokumenty aktualizované s každým vydáním .NET:

| Dokument | Účel |
|----------|------|
| [dotnet-whats-new](knowledge/dotnet-whats-new.md) | Funkce .NET 10 / C# 14 a jak je používat |
| [common-antipatterns](knowledge/common-antipatterns.md) | Vzory, které by Claude nikdy neměl generovat |
| [package-recommendations](knowledge/package-recommendations.md) | Prověřené NuGet balíčky s odůvodněním a „kdy NEPOUŽÍVAT" |
| [breaking-changes](knowledge/breaking-changes.md) | Úskalí migrace .NET |
| [common-infrastructure](knowledge/common-infrastructure.md) | Implementace k okopírování: Result, ValidationFilter, IExceptionHandler, IEndpointGroup + MapEndpoints, stránkování |
| [mediatr-to-mediator-migration](knowledge/mediatr-to-mediator-migration.md) | Průvodce migrací MediatR → Mediator (MIT, source-generated) krok za krokem |
| [decisions/](knowledge/decisions/) | Záznamy rozhodnutí o architektuře vysvětlující každý výchozí stav |

## Hooky a automatizační skripty (7)

Tři Claude Code hooky běží automaticky (deklarované v `hooks/hooks.json`); zbytek jsou git pre-commit hooky a workflow utility — viz [hooks/README.md](hooks/README.md) pro nastavení:

| Skript | Druh | Co dělá |
|--------|------|---------|
| `pre-bash-guard.sh` | Claude Code hook — PreToolUse (Bash) | Blokuje destruktivní git operace (force push, reset --hard), varuje u rizikových příkazů |
| `post-edit-format.sh` | Claude Code hook — PostToolUse (*.cs) | Automatické formátování C# souborů po editaci |
| `post-scaffold-restore.sh` | Claude Code hook — PostToolUse (*.csproj) | `dotnet restore` po změnách projektového souboru |
| `pre-commit-format.sh` | Git pre-commit (ruční instalace) | `dotnet format --verify-no-changes` zajišťuje konzistentní formátování |
| `pre-commit-antipattern.sh` | Git pre-commit (ruční instalace) | Detekuje `async void`, sync-over-async, `new HttpClient()` a `DateTime.Now` v řádcích přidávaných commitem ([proč text, ne analyzátor](knowledge/decisions/006-three-tier-antipattern-detection.md)) |
| `post-test-analyze.sh` | Utilita (pipe výstupu testů) | Parsuje výsledky testů a výstupuje akční shrnutí |
| `pre-build-validate.sh` | Utilita (spustit před buildem) | Validuje strukturu projektu (solution soubor, Directory.Build.props, testovací projekty) |

## Výchozí hodnoty a rozhodnutí

Každý výchozí stav je dokumentován ADR vysvětlujícím **proč**:

| Rozhodnutí | Výchozí | Proč |
|------------|---------|------|
| Architektura | Řízená poradcem | Nejdřív klade otázky, poté doporučí VSA, CA, DDD nebo Modular Monolith ([ADR-005](knowledge/decisions/005-multi-architecture.md)) |
| Zpracování chyb | Result pattern | Výjimky jsou pro výjimečné případy ([ADR-002](knowledge/decisions/002-result-over-exceptions.md)) |
| ORM | EF Core | Nejlepší vývojářská zkušenost pro většinu scénářů ([ADR-003](knowledge/decisions/003-ef-core-default-orm.md)) |
| Cachování | HybridCache | Vestavěná ochrana proti stampede, L1+L2 ([ADR-004](knowledge/decisions/004-hybrid-cache-default.md)) |
| API | Minimal APIs | Lehčí, kompozitní, nezávislé na architektuře |
| Testování | Integrace na prvním místě | `WebApplicationFactory` + `Testcontainers` místo in-memory fakeů |
| Čas | `TimeProvider` | Testovatelné, injektovatelné, konec s `DateTime.Now` |
| HTTP klienti | `IHttpClientFactory` | Konec s `new HttpClient()` a vyčerpáním socketů |

## Struktura repozitáře

```
dotnet-claude-kit/
├── CLAUDE.md                    # Instrukce pro vývoj TOHOTO repozitáře
├── AGENTS.md                    # Směrování a orchestrace agentů
├── agents/                      # 10 specializovaných agentů
├── skills/                      # 48 skills (vč. 16 slash-command workflow)
├── .claude/rules/               # 10 vždy načtených pravidel
├── templates/                   # 5 připravených CLAUDE.md šablon
├── knowledge/                   # Živé referenční dokumenty + ADR
├── mcp-configs/                 # Šablony konfigurace MCP serverů
├── hooks/                       # Claude Code hooky + git hooky + utility
├── docs/                        # Zkrácené + podrobné průvodce
├── .mcp.json                    # Registrace MCP serveru
├── .claude-plugin/              # Manifesty pro plugin marketplace
├── .cursor/rules/               # Kompatibilita s Cursor IDE
├── .codex/                      # Kompatibilita s Codex CLI
├── opencode.json                # OpenCode konfigurace (MCP + pravidla)
├── .opencode/                   # Kompatibilita s OpenCode
└── .github/workflows/           # CI validace
```

## Podpora více platforem

dotnet-claude-kit funguje s více nástroji pro AI kódování:

| Platforma | Konfigurační soubor | Co poskytuje |
|-----------|---------------------|--------------|
| **Claude Code** | `.claude-plugin/plugin.json` | Plná integrace: skills, agenti, příkazy, pravidla, hooky, MCP |
| **Cursor** | `.cursor/rules/dotnet-rules.md` | Konsolidovaná .NET pravidla pro Cursor IDE |
| **Codex CLI** | `.codex/AGENTS.md` | Konfigurace agentů odkazující na skills a agenty |
| **OpenCode** | `opencode.json` + `.opencode/AGENTS.md` | Roslyn MCP server, konsolidovaná pravidla a katalog agentů/skills |

## Dokumentace

| Průvodce | Pro koho | Obsah |
|----------|----------|-------|
| **[📖 How I Use dotnet-claude-kit](https://codewithmukesh.com/blog/dotnet-claude-kit-guide/)** | **Začněte zde** | **Instalace, aktualizace, první relace, každodenní workflow, úspory tokenů přes Roslyn MCP, příkazy pro zdraví kódu, FAQ, řešení problémů** |
| [Shorthand Guide](docs/shorthand-guide.md) | Rychlá reference | Všechny příkazy, skills, agenti, hooky, MCP nástroje s křížovou maticí |
| [Longform Guide](docs/longform-guide.md) | Hloubkový ponor | Workflow, optimalizace tokenů, autonomní vzory, řešení problémů |

---

<p align="center">
  <strong>📖 Kompletní průvodce: <a href="https://codewithmukesh.com/blog/dotnet-claude-kit-guide/">How I Use dotnet-claude-kit</a></strong>
</p>

<p align="center">
  Vytvořil <a href="https://codewithmukesh.com">Mukesh Murugan</a> &bull; Poháněno Claude Code &bull; Český fork: <a href="https://github.com/KindlMichal/dotnet-claude-kit">KindlMichal</a>
</p>
