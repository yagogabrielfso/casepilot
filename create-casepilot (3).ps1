# Scaffold generated from your foundation decisions. Review it, then run in PowerShell.
$ErrorActionPreference = "Stop"
$root = Join-Path $env:USERPROFILE 'source\repos\casepilot'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root
if (-not (git config user.name)) { throw "Configure your git identity first: git config --global user.name / user.email" }
dotnet new sln -n CasePilot; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new sln -n CasePilot" }
dotnet new gitignore; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new gitignore" }
dotnet new editorconfig; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new editorconfig" }
dotnet new classlib -n CasePilot.SharedKernel -o src/BuildingBlocks/CasePilot.SharedKernel; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new classlib -n CasePilot.SharedKernel -o src/BuildingBlocks/CasePilot.SharedKernel" }
dotnet new webapi -n CasePilot.Api -o src/CasePilot.Api; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new webapi -n CasePilot.Api -o src/CasePilot.Api" }
dotnet new classlib -n CasePilot.Modules.Cases -o src/Modules/Cases/CasePilot.Modules.Cases; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new classlib -n CasePilot.Modules.Cases -o src/Modules/Cases/CasePilot.Modules.Cases" }
New-Item -ItemType Directory -Force -Path 'src/Modules/Cases/CasePilot.Modules.Cases/Domain' | Out-Null
@'

'@ | Set-Content -Encoding utf8 -Path 'src/Modules/Cases/CasePilot.Modules.Cases/Domain/.gitkeep'
New-Item -ItemType Directory -Force -Path 'src/Modules/Cases/CasePilot.Modules.Cases/Application/Ports' | Out-Null
@'

'@ | Set-Content -Encoding utf8 -Path 'src/Modules/Cases/CasePilot.Modules.Cases/Application/Ports/.gitkeep'
New-Item -ItemType Directory -Force -Path 'src/Modules/Cases/CasePilot.Modules.Cases/Adapters/Inbound' | Out-Null
@'

'@ | Set-Content -Encoding utf8 -Path 'src/Modules/Cases/CasePilot.Modules.Cases/Adapters/Inbound/.gitkeep'
New-Item -ItemType Directory -Force -Path 'src/Modules/Cases/CasePilot.Modules.Cases/Adapters/Outbound' | Out-Null
@'

'@ | Set-Content -Encoding utf8 -Path 'src/Modules/Cases/CasePilot.Modules.Cases/Adapters/Outbound/.gitkeep'
dotnet new classlib -n CasePilot.Modules.Cases.Contracts -o src/Modules/Cases/CasePilot.Modules.Cases.Contracts; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new classlib -n CasePilot.Modules.Cases.Contracts -o src/Modules/Cases/CasePilot.Modules.Cases.Contracts" }
dotnet new xunit -n CasePilot.Modules.Cases.Tests -o tests/Cases/CasePilot.Modules.Cases.Tests; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new xunit -n CasePilot.Modules.Cases.Tests -o tests/Cases/CasePilot.Modules.Cases.Tests" }
dotnet new classlib -n CasePilot.Modules.Agents -o src/Modules/Agents/CasePilot.Modules.Agents; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new classlib -n CasePilot.Modules.Agents -o src/Modules/Agents/CasePilot.Modules.Agents" }
New-Item -ItemType Directory -Force -Path 'src/Modules/Agents/CasePilot.Modules.Agents/Domain' | Out-Null
@'

'@ | Set-Content -Encoding utf8 -Path 'src/Modules/Agents/CasePilot.Modules.Agents/Domain/.gitkeep'
New-Item -ItemType Directory -Force -Path 'src/Modules/Agents/CasePilot.Modules.Agents/Application/Ports' | Out-Null
@'

'@ | Set-Content -Encoding utf8 -Path 'src/Modules/Agents/CasePilot.Modules.Agents/Application/Ports/.gitkeep'
New-Item -ItemType Directory -Force -Path 'src/Modules/Agents/CasePilot.Modules.Agents/Adapters/Inbound' | Out-Null
@'

'@ | Set-Content -Encoding utf8 -Path 'src/Modules/Agents/CasePilot.Modules.Agents/Adapters/Inbound/.gitkeep'
New-Item -ItemType Directory -Force -Path 'src/Modules/Agents/CasePilot.Modules.Agents/Adapters/Outbound' | Out-Null
@'

'@ | Set-Content -Encoding utf8 -Path 'src/Modules/Agents/CasePilot.Modules.Agents/Adapters/Outbound/.gitkeep'
dotnet new classlib -n CasePilot.Modules.Agents.Contracts -o src/Modules/Agents/CasePilot.Modules.Agents.Contracts; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new classlib -n CasePilot.Modules.Agents.Contracts -o src/Modules/Agents/CasePilot.Modules.Agents.Contracts" }
dotnet new xunit -n CasePilot.Modules.Agents.Tests -o tests/Agents/CasePilot.Modules.Agents.Tests; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new xunit -n CasePilot.Modules.Agents.Tests -o tests/Agents/CasePilot.Modules.Agents.Tests" }
dotnet new xunit -n CasePilot.ArchitectureTests -o tests/CasePilot.ArchitectureTests; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new xunit -n CasePilot.ArchitectureTests -o tests/CasePilot.ArchitectureTests" }
dotnet new xunit -n CasePilot.IntegrationTests -o tests/CasePilot.IntegrationTests; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet new xunit -n CasePilot.IntegrationTests -o tests/CasePilot.IntegrationTests" }
New-Item -ItemType Directory -Force -Path 'tests/load' | Out-Null
@'

'@ | Set-Content -Encoding utf8 -Path 'tests/load/.gitkeep'
dotnet sln add src/BuildingBlocks/CasePilot.SharedKernel/CasePilot.SharedKernel.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet sln add src/BuildingBlocks/CasePilot.SharedKernel/CasePilot.SharedKernel.csproj" }
dotnet sln add src/CasePilot.Api/CasePilot.Api.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet sln add src/CasePilot.Api/CasePilot.Api.csproj" }
dotnet sln add src/Modules/Cases/CasePilot.Modules.Cases/CasePilot.Modules.Cases.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet sln add src/Modules/Cases/CasePilot.Modules.Cases/CasePilot.Modules.Cases.csproj" }
dotnet sln add src/Modules/Cases/CasePilot.Modules.Cases.Contracts/CasePilot.Modules.Cases.Contracts.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet sln add src/Modules/Cases/CasePilot.Modules.Cases.Contracts/CasePilot.Modules.Cases.Contracts.csproj" }
dotnet sln add tests/Cases/CasePilot.Modules.Cases.Tests/CasePilot.Modules.Cases.Tests.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet sln add tests/Cases/CasePilot.Modules.Cases.Tests/CasePilot.Modules.Cases.Tests.csproj" }
dotnet sln add src/Modules/Agents/CasePilot.Modules.Agents/CasePilot.Modules.Agents.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet sln add src/Modules/Agents/CasePilot.Modules.Agents/CasePilot.Modules.Agents.csproj" }
dotnet sln add src/Modules/Agents/CasePilot.Modules.Agents.Contracts/CasePilot.Modules.Agents.Contracts.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet sln add src/Modules/Agents/CasePilot.Modules.Agents.Contracts/CasePilot.Modules.Agents.Contracts.csproj" }
dotnet sln add tests/Agents/CasePilot.Modules.Agents.Tests/CasePilot.Modules.Agents.Tests.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet sln add tests/Agents/CasePilot.Modules.Agents.Tests/CasePilot.Modules.Agents.Tests.csproj" }
dotnet sln add tests/CasePilot.ArchitectureTests/CasePilot.ArchitectureTests.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet sln add tests/CasePilot.ArchitectureTests/CasePilot.ArchitectureTests.csproj" }
dotnet sln add tests/CasePilot.IntegrationTests/CasePilot.IntegrationTests.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet sln add tests/CasePilot.IntegrationTests/CasePilot.IntegrationTests.csproj" }
dotnet add src/CasePilot.Api/CasePilot.Api.csproj reference src/Modules/Cases/CasePilot.Modules.Cases/CasePilot.Modules.Cases.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet add src/CasePilot.Api/CasePilot.Api.csproj reference src/Modules/Cases/CasePilot.Modules.Cases/CasePilot.Modules.Cases.csproj" }
dotnet add src/Modules/Cases/CasePilot.Modules.Cases/CasePilot.Modules.Cases.csproj reference src/BuildingBlocks/CasePilot.SharedKernel/CasePilot.SharedKernel.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet add src/Modules/Cases/CasePilot.Modules.Cases/CasePilot.Modules.Cases.csproj reference src/BuildingBlocks/CasePilot.SharedKernel/CasePilot.SharedKernel.csproj" }
dotnet add src/Modules/Cases/CasePilot.Modules.Cases/CasePilot.Modules.Cases.csproj reference src/Modules/Cases/CasePilot.Modules.Cases.Contracts/CasePilot.Modules.Cases.Contracts.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet add src/Modules/Cases/CasePilot.Modules.Cases/CasePilot.Modules.Cases.csproj reference src/Modules/Cases/CasePilot.Modules.Cases.Contracts/CasePilot.Modules.Cases.Contracts.csproj" }
dotnet add tests/Cases/CasePilot.Modules.Cases.Tests/CasePilot.Modules.Cases.Tests.csproj reference src/Modules/Cases/CasePilot.Modules.Cases/CasePilot.Modules.Cases.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet add tests/Cases/CasePilot.Modules.Cases.Tests/CasePilot.Modules.Cases.Tests.csproj reference src/Modules/Cases/CasePilot.Modules.Cases/CasePilot.Modules.Cases.csproj" }
dotnet add src/CasePilot.Api/CasePilot.Api.csproj reference src/Modules/Agents/CasePilot.Modules.Agents/CasePilot.Modules.Agents.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet add src/CasePilot.Api/CasePilot.Api.csproj reference src/Modules/Agents/CasePilot.Modules.Agents/CasePilot.Modules.Agents.csproj" }
dotnet add src/Modules/Agents/CasePilot.Modules.Agents/CasePilot.Modules.Agents.csproj reference src/BuildingBlocks/CasePilot.SharedKernel/CasePilot.SharedKernel.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet add src/Modules/Agents/CasePilot.Modules.Agents/CasePilot.Modules.Agents.csproj reference src/BuildingBlocks/CasePilot.SharedKernel/CasePilot.SharedKernel.csproj" }
dotnet add src/Modules/Agents/CasePilot.Modules.Agents/CasePilot.Modules.Agents.csproj reference src/Modules/Agents/CasePilot.Modules.Agents.Contracts/CasePilot.Modules.Agents.Contracts.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet add src/Modules/Agents/CasePilot.Modules.Agents/CasePilot.Modules.Agents.csproj reference src/Modules/Agents/CasePilot.Modules.Agents.Contracts/CasePilot.Modules.Agents.Contracts.csproj" }
dotnet add tests/Agents/CasePilot.Modules.Agents.Tests/CasePilot.Modules.Agents.Tests.csproj reference src/Modules/Agents/CasePilot.Modules.Agents/CasePilot.Modules.Agents.csproj; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet add tests/Agents/CasePilot.Modules.Agents.Tests/CasePilot.Modules.Agents.Tests.csproj reference src/Modules/Agents/CasePilot.Modules.Agents/CasePilot.Modules.Agents.csproj" }
New-Item -ItemType Directory -Force -Path 'docs/adr' | Out-Null
New-Item -ItemType Directory -Force -Path 'docs/architecture' | Out-Null
New-Item -ItemType Directory -Force -Path 'docs/architecture' | Out-Null
@'

'@ | Set-Content -Encoding utf8 -Path 'docs/architecture/.gitkeep'
@'
# Architecture Decision Records

- [0001. Deployment style](0001-deployment-style.md) — Modular monolith
- [0002. Repository and private packs](0002-repository-and-private-packs.md) — Public core, private packs outside
- [0003. Architecture inside each module](0003-architecture-inside-each-module.md) — Hexagonal (ports and adapters)
- [0004. Tenant isolation](0004-tenant-isolation.md) — Tenant from the session, filter in one place
- [0005. Where AI is used](0005-where-ai-is-used.md) — Fixed workflow, AI where it earns its place
- [0006. How the code talks to the model](0006-how-the-code-talks-to-the-model.md) — Own port, with a deterministic adapter
- [0007. Who authorizes an action](0007-who-authorizes-an-action.md) — Agent proposes, server checks, person approves
- [0008. Cost and context control](0008-cost-and-context-control.md) — Reserve before the call, record the owner
- [0009. How another system plugs in](0009-how-another-system-plugs-in.md) — MCP to read, HTTP to act
- [0010. Quality strategy](0010-quality-strategy.md) — Tests for the rules, evaluations for the answers

'@ | Set-Content -Encoding utf8 -Path 'docs/adr/README.md'
@'
# 0001. Deployment style

Status: Accepted
Date: 2026-12-22

## Context
One developer. Two uses from the first version: a public refund demo and a private operations pack. A case may wait hours for a person.

## Options considered
- Microservices
- Modular monolith
- Serverless functions
- Monolith without modules

## Decision
Modular monolith.

## Justification
One deployable. Each module hides its internals and exposes a contract.

## Consequences
- One thing to run, with cases and agents apart in the code.
- Tests must enforce the boundaries, or the modules slowly merge.

'@ | Set-Content -Encoding utf8 -Path 'docs/adr/0001-deployment-style.md'
@'
# 0002. Repository and private packs

Status: Accepted
Date: 2026-12-22

## Context
The project is a public portfolio. One of its uses reads the operation of a real business, with customers and private prompts.

## Options considered
- Public core, private packs outside
- Everything in one public repository
- Everything private

## Decision
Public core, private packs outside.

## Justification
The core repository holds the contract and the demo pack. Other packs live with their owners

## Consequences
- A visitor runs the demo, and the business keeps its rules and data.
- The contract needs versions: changing it can break a pack you cannot see from here.

'@ | Set-Content -Encoding utf8 -Path 'docs/adr/0002-repository-and-private-packs.md'
@'
# 0003. Architecture inside each module

Status: Accepted
Date: 2026-12-22

## Context
The model, its provider and the tools will change. The rules about who may see a case and what may be executed must not.

## Options considered
- N-tier layers
- Vertical slices
- Hexagonal (ports and adapters)
- Clean Architecture

## Decision
Hexagonal (ports and adapters).

## Justification
The core owns interfaces called ports. HTTP, database, model and tools are adapters

## Consequences
- The rule states what it needs, and the model and tools plug in from outside.
- There are more interfaces. Create one when something outside the core is really behind it.

'@ | Set-Content -Encoding utf8 -Path 'docs/adr/0003-architecture-inside-each-module.md'
@'
# 0004. Tenant isolation

Status: Accepted
Date: 2026-12-22

## Context
Two stores share the system and may use the same case number. An agent that reads the wrong store leaks a customer.

## Options considered
- The caller sends the tenant
- One database per tenant
- Tenant from the session, filter in one place

## Decision
Tenant from the session, filter in one place.

## Justification
Shared tables with a tenant column, filtered by the data acces

## Consequences
- The caller cannot choose the store, and every read goes through the same filter.
- One query outside that path leaks data, so a test must try every route.

'@ | Set-Content -Encoding utf8 -Path 'docs/adr/0004-tenant-isolation.md'
@'
# 0005. Where AI is used

Status: Accepted
Date: 2026-12-22

## Context
Checking 12 days against a 14-day limit is arithmetic. Understanding a confused message is not. You will have to defend every model call.

## Options considered
- Agent for everything
- Fixed workflow, AI where it earns its place
- Rules only

## Decision
Fixed workflow, AI where it earns its place.

## Justification
Code runs known steps. A model step enters after beating the baseline

## Consequences
- Rules decide what can be computed. The model handles open text.
- You keep two kinds of step, and the line between them needs a review as cases change.

'@ | Set-Content -Encoding utf8 -Path 'docs/adr/0005-where-ai-is-used.md'
@'
# 0006. How the code talks to the model

Status: Accepted
Date: 2026-12-22

## Context
A visitor should run the project without an AI key. The tests must not cost money or change result between runs.

## Options considered
- Own port, with a deterministic adapter
- Provider SDK inside the handlers
- Agent framework everywhere

## Decision
Own port, with a deterministic adapter.

## Justification
An interface in your words, one real adapter and one with fixed answers

## Consequences
- Tests and demo run without a key, and a provider change stays in one class.
- The fake proves your code, not the quality of the model. Evaluations are still needed.

'@ | Set-Content -Encoding utf8 -Path 'docs/adr/0006-how-the-code-talks-to-the-model.md'
@'
# 0007. Who authorizes an action

Status: Accepted
Date: 2026-12-22

## Context
The agent can suggest returning money. It reads text written by strangers, which may contain instructions.

## Options considered
- The agent executes
- Automatic below a limit
- Agent proposes, server checks, person approves

## Decision
Agent proposes, server checks, person approves.

## Justification
An approval is valid for one exact version of one proposal.

## Consequences
- Nothing happens without a check that the text cannot influence.
- Someone has to review, so the screen must show the evidence and take seconds to read.

'@ | Set-Content -Encoding utf8 -Path 'docs/adr/0007-who-authorizes-an-action.md'
@'
# 0008. Cost and context control

Status: Accepted
Date: 2026-12-22

## Context
An agent in a loop can spend a month of budget in an afternoon. The bill arrives without saying which case caused it.

## Options considered
- Maximum tokens per call
- Reserve before the call, record the owner
- Read the monthly bill

## Decision
Reserve before the call, record the owner.

## Justification
Estimeate, reserve, call, settle. The carge carries tenant, case version and step

## Consequences
- The limit acts before the money leaves, and every charge has a case.
- It needs an estimate and a shared counter. Calls that never answered count as spent until checked.

'@ | Set-Content -Encoding utf8 -Path 'docs/adr/0008-cost-and-context-control.md'
@'
# 0009. How another system plugs in

Status: Accepted
Date: 2026-12-22

## Context
The first real consumer is written in Python and already in use. If CasePilot stops, that system must keep working.

## Options considered
- Read its database directly
- Shared library
- MCP to read, HTTP to act

## Decision
MCP to read, HTTP to act.

## Justification
Model context protocol tools for reading. One HTTP endpoint for the approved action

## Consequences
- Each side keeps its language, its permissions and its release.
- There are two contracts to version, and the network can fail between them.

'@ | Set-Content -Encoding utf8 -Path 'docs/adr/0009-how-another-system-plugs-in.md'
@'
# 0010. Quality strategy

Status: Accepted
Date: 2026-12-22

## Context
Part of the system always answers the same, and part does not. A new prompt may fix three cases and break ten.

## Options considered
- Try some cases by hand
- Evaluations only
- Tests for the rules, evaluations for the answers

## Decision
Tests for the rules, evaluations for the answers.

## Justification
Unit, architecture and integration tests on every pull request, plus a versioned evaluation set

## Consequences
- What must never happen blocks the release, and what varies is measured.
- Two suites to maintain. The one with the real model runs less often because it costs money.

'@ | Set-Content -Encoding utf8 -Path 'docs/adr/0010-quality-strategy.md'
@'
# CasePilot

> Write this yourself: the problem, the architecture diagram, the decisions (see docs/adr), how to run it, and the results with numbers.

## Architecture decisions
See [docs/adr](docs/adr/README.md).

'@ | Set-Content -Encoding utf8 -Path 'README.md'
dotnet build; if ($LASTEXITCODE -ne 0) { throw "failed: dotnet build" }
git init -b main; if ($LASTEXITCODE -ne 0) { throw "failed: git init -b main" }
git add -A; if ($LASTEXITCODE -ne 0) { throw "failed: git add -A" }
git commit -m "chore: scaffold solution from the foundation decisions (ADR 0001-0010)"; if ($LASTEXITCODE -ne 0) { throw "failed: git commit -m `"chore: scaffold solution from the foundation decisions (ADR 0001-0010)`"" }
Invoke-Item (Get-ChildItem -Filter *.sln* | Select-Object -First 1).FullName
