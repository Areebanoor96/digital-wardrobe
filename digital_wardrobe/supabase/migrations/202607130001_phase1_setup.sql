-- Phase 1: persist whether a user has completed the first-run setup flow.
alter table profiles
  add column if not exists setup_completed boolean not null default false;

-- Existing accounts created before this migration should still be able to use
-- the setup flow; no backfill is applied intentionally.
