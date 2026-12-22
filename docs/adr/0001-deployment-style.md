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

