# Project Rules

## Scope discipline
- All implementation work must follow the documents in the MD FILES - FULL SCOPE folder.
- Do not add major features outside the approved phase plan.
- Keep the app aligned to the MVP before expanding into premium features.

## Delivery order
- Build the foundation first.
- Implement UI flows before heavy backend logic where possible.
- Connect the backend only after the frontend contract is clear.

## Technical standards
- Flutter app for iOS + Android.
- Supabase for auth, database, storage, and scheduled jobs.
- Riverpod + go_router for app state and navigation.
- Write tests for matching logic and critical paths.

## Strict session logging rule
- **Every session MUST be logged in `sessions.md` before finishing.** No exceptions.
- Each entry follows the handoff format: what was completed, what is blocked, what should be done next, dependency on another agent.
- The entry must include a date heading and the agent name/type that performed the work.
- Future agents must read `sessions.md` first to understand the current state before taking any action.
- Do not overwrite or delete past session entries — only append.

## Collaboration rules
- Keep agents.md current if team roles change.
- Make small, reviewable changes.
- Never commit secrets, tokens, or private keys.

## Release rule
A phase is considered complete only when the relevant screens, data flow, and tests are working together.
