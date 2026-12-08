# Feature roadmap

This is a planning record, not an implementation or deployment claim. The phase
order below is provisional. No database changes, API integration, or Flutter
feature work is authorized by this record alone.

## Current source status

| Area | Source status |
| --- | --- |
| Module 1 authentication and authorization | Implemented in Flutter source; owner verification remains separate. |
| Module 2B devotional data foundation | Repositories implemented; project notes say the owner applied the foundation migrations. |
| Module 2C devotional reader | Reader and private reflection UI implemented; live table/RPC presence confirmed on 2026-12-07, with runtime verification still pending. |
| Module 2D devotional calendar | Member calendar UI and repository call implemented; live calendar/daily-activity object presence confirmed on 2026-12-07, with runtime verification still pending. |
| Member notebook | Navigation placeholder; no notebook screen. |
| Member progress | Navigation placeholder; no progress screen. |
| Devotional history | Dashboard placeholder; no history screen. |
| Notifications | Navigation placeholder; no notification service or inbox screen. |

## Future phases

### Phase 1 — Bible text provider

The devotional reader now uses `StructuredBibleProvider` backed by the Free Use
Bible API. It loads public-domain English and Tagalog translations, supports
searchable translation selection, and fetches devotional passages with source
paragraph and poetry markers. The provider interface also
supports book, chapter-list, and full-chapter requests for Phase 2. The API
needs no client secret. This is source implementation only; owner runtime
verification remains pending. See [`phase-1-bible-api.md`](phase-1-bible-api.md)
for scope, licensing, source limitations, and manual checks.

### Phase 2 — Personal Bible reading plan

The owner supplied a chronological year schedule and confirmed that its dated
readings are required. A read-only schedule, dashboard entry, and Bible passage
page are now in local source. Completion, progress, and streak tracking remain
blocked on a refreshed database contract and an owner-reviewed migration. See
[`phase-2-bible-reading-plan.md`](phase-2-bible-reading-plan.md).

Add Bible-only reading, separate from official devotionals and their completion
or Read/Reflected records. The supplied chronological schedule assigns dated
readings, sometimes spanning verse ranges and multiple books. A member earns
at most one Bible-plan streak day by completing every assignment for that date;
extra reading does not multiply the streak. Track actual reading by member and
Asia/Manila calendar day. The earlier personal daily-minimum idea needs a
separate product decision because it no longer defines the required plan's
streak. Past dates can be viewed but cannot be marked later. Historical-edit
rules remain to be finalized. Keep
Bible reading progress separate from devotional progress.

### Phase 3 — Daily memory verse

Allow a member to choose a verse from a devotional or Bible reading as their
memory verse for the day. Show it in the devotional reader and on the member
home page. Decide whether there is one verse per calendar day or one current
verse that remains until replaced, whether past verses remain in a private
history, and how the verse is selected or edited. Preserve the translation and
reference with the verse and follow the Bible provider's text-use rules.

### Later member features

Implement the existing notebook, progress, history, and notifications
placeholders as separately scoped features. Progress should distinguish
devotional participation from the new Bible reading plan. Private reflections
and memory verses must remain member-owned; administrative reporting must not
expose their contents.

## Implementation gate

The local evidence and owner checks are recorded in
[`phase-0-database-status-audit.md`](phase-0-database-status-audit.md).
Before database-dependent work, reconcile `docs/supabase-schema.md` with a
fresh generated `database.types.ts` from the confirmed project and compare its
contract with Dart mappings. Draft any new schema and RLS changes for owner
review; the project owner performs migration, testing, and deployment.
