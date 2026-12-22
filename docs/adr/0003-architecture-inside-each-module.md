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

