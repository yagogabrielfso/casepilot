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

