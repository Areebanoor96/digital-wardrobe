# Agent Collaboration Guide

## Purpose
This file defines how multiple agents should work together on the Digital Wardrobe project without drifting from the project scope.

## Core roles
- Product/Scope Lead: keeps work aligned to the plan in the MD FILES - FULL SCOPE folder.
- Frontend Flutter Agent: builds screens, widgets, state, themes, and user flows.
- Backend/Supabase Agent: creates schemas, auth, storage, edge functions, and policies.
- QA/Testing Agent: writes and runs tests for logic and critical flows.

## Working rules
1. Always check the scope documents before building a feature.
2. Follow the phase order: Phase 0 foundation first, then MVP features.
3. Prefer frontend-first delivery. If backend work is required, shape the contract first and keep the UI usable.
4. Do not introduce features from Phase 2 or Phase 3 before Phase 1 is stable.
5. **Read `sessions.md` first on every session start** to know where things stand. **Log this session in `sessions.md` before finishing** using the handoff format.
6. Keep the shared docs updated after meaningful progress.

## Handoff format
Each agent should provide:
- What was completed
- What is blocked
- What should be done next
- Any dependency on another agent

## Default execution order
- UI shell and navigation
- domain models and providers
- Supabase integration
- feature implementation
- tests and polish
