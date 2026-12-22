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

