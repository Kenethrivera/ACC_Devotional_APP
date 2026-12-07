# Phase 0: devotional database status audit

Local source and live metadata audit: 2026-12-07. The live check used read-only
catalog queries in the Supabase dashboard for project
`yjowlzmwguphrajrlqbj` (main production branch). No migration or application
command was run. Presence and current definitions can be observed, but the
original migration execution history was not established.

## Findings

| Area | Local evidence | Live status |
| --- | --- | --- |
| Module 2B foundation | All six expected tables and five public RPCs are present in the live project. | Live object presence verified; exact columns and runtime behavior not yet compared. |
| Module 2C reader and any-day scheduling | All six expected tables and both RPCs are present. The weekday assignment constraint is absent, and the publication function contains no `isodow` reference. | Live object presence and these scheduling markers verified. |
| Module 2D calendar RPC | `get_my_devotional_calendar_month(p_month date) -> jsonb` is present as `SECURITY INVOKER` with an empty `search_path`. | Live RPC signature and security mode verified. |
| Daily activity streak | `member_devotional_daily_activity` is present with RLS. The opening, reflection-save, and calendar RPC definitions reference it; the calendar RPC contains `current_streak`. | Live object and code markers verified; actual streak results untested. |

The catalog returned **13/13 expected devotional tables**, with RLS enabled on
all 13. The eight inspected public devotional RPCs are present with the
expected argument and return types. All eight have an empty fixed
`search_path`; the calendar and Manila-date helpers are `SECURITY INVOKER`, and
the other six are `SECURITY DEFINER`.

The live policies inspected for private reflections, reflection blocks,
highlights, and reader preferences restrict reads to the owning member.
Reading-state metadata has the intended owner-or-admin read policy. Daily
activity has an owner-only SELECT policy; `authenticated` has SELECT but no
direct INSERT, UPDATE, or DELETE table privilege. This is a catalog review,
not a signed-in member/admin access test.

`database.types.ts` is **not empty**: it contains `user_roles` and two role
management RPCs. It contains none of the Module 2B, 2C, calendar, or daily
activity objects. The older claim that it exports all six Module 2B tables and
the later claim that it is empty are both inconsistent with the file currently
in this repository. Its content is insufficient to verify the Dart devotional
row mappings or RPC signatures.

`supabase/schema.sql` is empty, and the repository contains SQL proposals rather
than a local applied-migration ledger. The live metadata resolves object
presence, but does not prove that the checked-in proposals were the exact SQL
scripts used. The Flutter member repository calls the 2B, 2C, and calendar
objects; app behavior has not been exercised.

## Remaining verification

Regenerate **`database.types.ts`** from this project without credentials and
compare its complete table, relationship, nullability, and RPC shapes with the
Dart models and repositories. The current file is stale. For an exact
migration record, also inspect the project's migration history. Remaining
checks include:

1. Exact column types, nullable fields, defaults, keys, and relationships for
   all 13 devotional tables, compared against Dart row mappers.
2. Complete function-body comparison with the reviewed SQL proposals, plus
   execution privileges and trigger behavior. The marker checks above do not
   establish complete equivalence.
3. Owner-run member/admin runtime checks for opening, saving a private
   reflection, calendar month loading, any-day scheduling, and Manila-day
   streak behavior.

Generated types can confirm exported object names and types, but cannot prove
RLS policies, grants, trigger behavior, or function-body equivalence. Do
**not** reapply any 2C or 2D proposal: their objects are already present, and
some scripts create objects without `IF NOT EXISTS`. The
scheduled-date streak correction in
`database/proposed/20261102_02_fix_historical_devotional_streak.sql` is
superseded and should not be applied.

## Phase 0 result

The live status question is resolved: Module 2B, Module 2C, the calendar RPC,
and the daily activity streak structures are present in the intended project.
The exact historical migration record was not established. Phase 1 Bible API
planning can proceed. Before new database-dependent implementation, refresh
the generated schema snapshot and complete the contract comparisons above.
