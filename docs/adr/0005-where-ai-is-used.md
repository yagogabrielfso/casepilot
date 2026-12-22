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

