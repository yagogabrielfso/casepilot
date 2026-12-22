# 0004. Tenant isolation

Status: Accepted
Date: 2026-12-22

## Context
Two stores share the system and may use the same case number. An agent that reads the wrong store leaks a customer.

## Options considered
- The caller sends the tenant
- One database per tenant
- Tenant from the session, filter in one place

## Decision
Tenant from the session, filter in one place.

## Justification
Shared tables with a tenant column, filtered by the data acces

## Consequences
- The caller cannot choose the store, and every read goes through the same filter.
- One query outside that path leaks data, so a test must try every route.

