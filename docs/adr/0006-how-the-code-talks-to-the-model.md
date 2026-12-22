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

