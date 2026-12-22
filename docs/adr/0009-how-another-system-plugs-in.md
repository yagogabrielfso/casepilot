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

