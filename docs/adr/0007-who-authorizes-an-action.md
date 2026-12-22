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

