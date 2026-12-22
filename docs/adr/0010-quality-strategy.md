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

