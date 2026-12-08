# Phase 2 Bible reading plan: source implementation status

This is an in-progress implementation, not a claim of deployed tracking.

## Implemented locally

- The owner-supplied chronological plan is bundled as 365 month/day entries in
  `asset/data/bible_in_a_year.json`. It repeats by calendar year. February 29
  has no source assignment and is neutral.
- A dashboard card opens a separate Bible-plan page. The page shows the exact
  dated assignment, expands chapter ranges and verse ranges into readable
  passages, supports date browsing, and opens each passage using the existing
  public-domain Bible provider.
- The plan reader is independent of devotional completion. Opening a passage
  never claims it was read. It uses the existing member-private Bible highlight
  repository for four preset colors and removal. The UI explicitly says
  tracking is not connected.
- `database/proposed/20261208_01_bible_reading_plan.sql` drafts the schedule,
  owner-private read table, guarded completion RPC, and month/streak RPC. It is
  **not applied**. The owner must review it against the intended project and
  refresh generated database types. No database command was run.

## Product rule confirmed

The PDF's dated schedule is required. A date earns at most one Bible-plan
streak day only when all assigned passages have been marked read on that
scheduled Asia/Manila day. Additional reading never multiplies a streak.
Members may view past assignments but cannot mark them later. The Bible-plan
streak is separate from devotional progress.

## Contract blocker

`database.types.ts` currently exposes only `public.user_roles` and two
role-management RPCs. `docs/supabase-schema.md` confirms it is stale. Repository
instructions forbid assuming new live table/function shapes or connecting to
Supabase. Therefore no member completion, saved progress, or streak repository
has been wired. The project owner must review/apply the proposed migration and
refresh the generated types from the intended project before that work.

## Owner checks after the contract is restored

1. Review all 365 source assignments against the supplied PDF, especially
   mixed passages in May, October, and December.
2. Verify the plan page on web and Android, including book, chapter, and verse
   range reading in ASV and available Tagalog translations.
3. Verify that a plan read does not mark the devotional read, and that plan
   highlights remain private once connected.
4. After a completed migration and repository wiring, check partial days,
   exact daily completion, repeat attempts, catch-up, year rollover, February
   29, and Asia/Manila midnight behavior.

Not tested; no Flutter, Supabase, or Git commands were run.
