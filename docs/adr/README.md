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

