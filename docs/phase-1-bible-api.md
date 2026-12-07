# Phase 1 — Bible API integration

## Current source

The devotional reader uses the [Free Use Bible API](https://bible.helloao.org/docs/guide/getting-started.html) through `StructuredBibleProvider`. Its chapter endpoint supplies verse text plus [paragraph, heading, line break, and poetry indentation markers](https://bible.helloao.org/docs/reference/translations/standard.html). The reader turns those source markers into paragraph spacing and poetry lines for both the selected passage and Read full chapter. Opening titles, including Psalm 23's “A Psalm of David.”, appear above the full chapter text. ASV chapters without source headings show BSB's public-domain editorial headings before their matching verses; ASV verse text remains ASV. Bible prose uses justified alignment on a blue-white reading surface with a visible blue border. It does not infer paragraph breaks from verse numbers or punctuation. The full chapter stays inside the existing bounded, independently scrolling translation card.

The translation picker loads the live catalog and includes English and Tagalog entries only when the catalog explicitly marks `license.publicDomain == true`. It includes ASV by default and Ang Dating Biblia in Tagalog. Other public domain editions remain available for comparison; there is no two-translation limit. Existing saved ASV, WEB, TAGALOG, KJV, BBE, DARBY, and DRA identifiers are mapped to their corresponding source identifiers. The picker has All, English, and Tagalog categories combined with search. It remains a modal on web and a bottom sheet on mobile. Change replaces a displayed translation; Add appends one for the visit. Account settings for changing the saved default remain a separate task.

The provider supplies passages, books, chapter lists, and full chapters through `BibleProvider`. The independent Bible reading plan, daily minimum, and streak tracking are not implemented. This change needs no schema, Supabase, package, or deployment change.

## License and layout boundaries

- The selected public domain editions do not require a Bible API key. The app fetches content on demand and does not bundle a Bible corpus.
- Copyrighted translations such as NIV, ESV, NLT, and modern Tagalog editions need a separate license and provider review before inclusion.
- Layout quality depends on the source translation. A chapter with explicit poetry and paragraph markers renders them; a translation that lacks those markers cannot gain reliable editorial divisions from this API.
- The old `BibleApiProvider` remains as a legacy optional provider. The devotional screen defaults to `StructuredBibleProvider`.

## Runtime behavior

Successful catalog, book, chapter, and passage responses are cached in memory for the app session. Failed responses leave the cache so Retry can fetch again. If the optional BSB heading request fails, the selected ASV chapter still displays without those headings. The source is a third-party network service, so availability, CORS behavior, and catalog entries can change. Bible text selection and highlights use offsets in the newly formatted passage string. Older highlights tied to previous plain-text offsets remain stored but display only if their selected text still matches at the same offsets.

## Owner manual checks

1. Run the normal Flutter validation and app launch on web and Android. No package install is expected.
2. Open a devotional using Proverbs 3:5-6 and 2 Corinthians 5:7. Check ASV passage text, inline verse numbers, poetry line breaks, and paragraph spacing against the source.
3. Expand Read full chapter for ASV Proverbs 3, 2 Corinthians 5, and Psalm 23. Check the BSB headings before their matching verses in Proverbs 3 and 2 Corinthians 5. Check Psalm 23's native “A Psalm of David.” title, justified prose, poetry, and independent chapter scrolling. Collapse back to the passage.
4. Open the translation picker on web and mobile. Switch among All, English, and Tagalog; search for ASV, KJV, BSB, WEB, and Ang Dating Biblia. Add and change translations and check their text.
5. Try an invalid reference, disconnected network, Retry, and an older saved highlight. Confirm the devotional stays usable and errors are clear.

## Unverified risks

No Flutter commands, tests, Git commands, or Supabase calls were run. The source JSON shapes were inspected in the browser for ASV Proverbs 3, ASV 2 Corinthians 5, Tagalog Genesis 9, and the translation and book catalogs, but app rendering and network behavior still require owner runtime checks.

