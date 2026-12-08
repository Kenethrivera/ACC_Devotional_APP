import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/acc_brand_mark.dart';
import '../../dashboard/presentation/widgets/dashboard_date_utils.dart';
import '../../devotional/data/structured_bible_provider.dart';
import '../../devotional/domain/bible/bible_provider.dart';
import '../../devotional/domain/models/text_highlight.dart';
import '../../devotional/domain/repositories/devotional_repository.dart';
import '../domain/reading_plan.dart';

PreferredSizeWidget _readingAppBar() => AppBar(
  titleSpacing: 4,
  title: Row(children: [
    const AccBrandMark(height: 32, maxWidth: 32),
    const SizedBox(width: 9),
    Flexible(child: Text('Power of 4+ · The Fresh Page',
      maxLines: 1, overflow: TextOverflow.ellipsis,
      style: GoogleFonts.lora(color: AppColors.navy,
        fontSize: 17, fontWeight: FontWeight.w700))),
  ]),
);

/// Read-only schedule until the owner applies the proposed progress migration
/// and refreshes the generated database contract.
class BibleReadingPlanScreen extends StatefulWidget {
  final DevotionalRepository devotionalRepository;

  const BibleReadingPlanScreen({
    super.key,
    required this.devotionalRepository,
  });

  @override
  State<BibleReadingPlanScreen> createState() => _BibleReadingPlanScreenState();
}

class _BibleReadingPlanScreenState extends State<BibleReadingPlanScreen> {
  late Future<ReadingPlan> _schedule;
  late DateTime _selected;

  @override
  void initState() {
    super.initState();
    _selected = manilaNow();
    _schedule = ReadingPlan.load();
  }

  void _retry() {
    setState(() {
      _schedule = ReadingPlan.load();
    });
  }

  Future<void> _chooseDate() async {
    final date = await showDialog<DateTime>(
      context: context,
      builder: (dialogContext) {
        var choice = _selected;
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: StatefulBuilder(builder: (context, update) => Padding(
              padding: const EdgeInsets.all(16),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text('Choose a reading date', style: GoogleFonts.lora(
                  color: AppColors.navy, fontSize: 20, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                CalendarDatePicker(
                  initialDate: choice,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2100, 12, 31),
                  onDateChanged: (value) => update(() => choice = value),
                ),
                Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                  TextButton(onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Cancel')),
                  FilledButton(onPressed: () => Navigator.pop(dialogContext, choice),
                    child: const Text('View date')),
                ]),
              ]),
            )),
          ),
        );
      },
    );
    if (date != null) setState(() => _selected = date);
  }

  void _openPassage(PlanPassage passage) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) =>
      _PlanPassageReader(
        passage: passage,
        repository: widget.devotionalRepository,
      ),
    ));
  }

  Widget _card({required Widget child, EdgeInsetsGeometry? padding}) => Container(
    padding: padding ?? const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: AppColors.border),
      boxShadow: const [BoxShadow(color: Color(0x0D102F4E),
        blurRadius: 18, offset: Offset(0, 7))],
    ),
    child: child,
  );

  Widget _assignment(PlanDay? day, bool isToday) => _card(child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(children: [
        const Icon(Icons.menu_book_rounded, color: AppColors.primary, size: 25),
        const SizedBox(width: 10),
        Expanded(child: Text(isToday ? 'Today’s chapters' : 'Assigned chapters',
          style: GoogleFonts.lora(color: AppColors.navy,
            fontSize: 20, fontWeight: FontWeight.w700))),
      ]),
      const SizedBox(height: 6),
      Wrap(spacing: 12, runSpacing: 2,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
        Text(fullManilaDate(_selected),
          style: const TextStyle(color: AppColors.mutedText, fontSize: 13)),
        TextButton.icon(onPressed: _chooseDate,
          icon: const Icon(Icons.calendar_month_outlined, size: 18),
          label: const Text('Choose date')),
      ]),
      if (day != null) ...[
        const SizedBox(height: 5),
        Text(day.sourceReading,
          style: const TextStyle(color: AppColors.navy,
            fontWeight: FontWeight.w700)),
        const SizedBox(height: 16),
        for (final passage in day.passages) Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Material(
            color: const Color(0xFFF8FBFE),
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => _openPassage(passage),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(children: [
                  const Icon(Icons.auto_stories_rounded,
                    color: AppColors.primary, size: 21),
                  const SizedBox(width: 13),
                  Expanded(child: Text(passage.reference,
                    style: GoogleFonts.lora(color: AppColors.navy,
                      fontSize: 16, fontWeight: FontWeight.w600))),
                  const Text('Open reading', style: TextStyle(
                    color: AppColors.primary, fontSize: 12,
                    fontWeight: FontWeight.w700)),
                  const SizedBox(width: 5),
                  const Icon(Icons.chevron_right_rounded,
                    color: AppColors.primary),
                ]),
              ),
            ),
          ),
        ),
        if (isToday && day.passages.isNotEmpty) ...[
          const SizedBox(height: 8),
          SizedBox(width: double.infinity, child: FilledButton.icon(
            onPressed: () => _openPassage(day.passages.first),
            icon: const Icon(Icons.menu_book_outlined),
            label: const Text('Start today’s reading'),
          )),
        ],
      ] else ...[
        const SizedBox(height: 16),
        const Text('No assignment for this date. The 365-day schedule '
          'does not assign February 29.'),
      ],
    ],
  ));

  Widget _calendar() => _card(child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(children: [
        const Icon(Icons.calendar_month_outlined, color: AppColors.primary),
        const SizedBox(width: 9),
        Expanded(child: Text('Reading calendar', style: GoogleFonts.lora(
          color: AppColors.navy, fontSize: 19, fontWeight: FontWeight.w700))),
      ]),
      const SizedBox(height: 4),
      const Text('Select a date to view its assigned chapters.',
        style: TextStyle(color: AppColors.mutedText, fontSize: 12)),
      const SizedBox(height: 8),
      CalendarDatePicker(
        key: ValueKey('${_selected.year}-${_selected.month}-${_selected.day}'),
        initialDate: _selected,
        firstDate: DateTime(2020),
        lastDate: DateTime(2100, 12, 31),
        onDateChanged: (date) => setState(() => _selected = date),
      ),
    ],
  ));

  Widget _summaryTile(IconData icon, String label, String value) => _card(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
    child: Row(children: [
      Icon(icon, color: AppColors.primary, size: 21),
      const SizedBox(width: 10),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AppColors.mutedText,
            fontSize: 11, fontWeight: FontWeight.w700)),
          const SizedBox(height: 3),
          Text(value, style: GoogleFonts.lora(color: AppColors.navy,
            fontSize: 15, fontWeight: FontWeight.w700)),
        ])),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _readingAppBar(),
      body: FutureBuilder<ReadingPlan>(
        future: _schedule,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            if (snapshot.hasError) {
              final missingAsset = snapshot.error.toString().contains(
                'Unable to load asset',
              );
              return Center(child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.menu_book_outlined,
                        color: AppColors.primary, size: 32),
                      const SizedBox(height: 14),
                      Text(missingAsset
                        ? 'The schedule was not included in this running app. '
                          'Stop and relaunch Flutter to load the new asset.'
                        : 'The reading schedule could not be loaded.',
                        textAlign: TextAlign.center),
                      const SizedBox(height: 12),
                      OutlinedButton(onPressed: _retry,
                        child: const Text('Retry')),
                    ],
                  ),
                ),
              ));
            }
            return const Center(child: CircularProgressIndicator());
          }
          final plan = snapshot.data!;
          final day = plan.forDate(_selected);
          final nextDate = DateTime(
            _selected.year, _selected.month, _selected.day + 1,
          );
          final nextDay = plan.forDate(nextDate);
          final now = manilaNow();
          final isToday = _selected.year == now.year &&
            _selected.month == now.month && _selected.day == now.day;
          return LayoutBuilder(builder: (context, constraints) {
            final desktop = constraints.maxWidth >= 850;
            return Center(child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: ListView(padding: EdgeInsets.all(desktop ? 26 : 16),
                children: [
                  const Text('BIBLE READING PLAN', style: TextStyle(
                    color: AppColors.primary, fontSize: 11,
                    fontWeight: FontWeight.w800, letterSpacing: 1.4)),
                  const SizedBox(height: 6),
                  Text('Chronological Bible in a Year',
                    style: GoogleFonts.lora(color: AppColors.navy,
                      fontSize: desktop ? 30 : 25,
                      fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  const Text('Read the chapters assigned for each date. '
                    'The year schedule is separate from daily devotion.',
                    style: TextStyle(color: AppColors.mutedText)),
                  const SizedBox(height: 18),
                  if (desktop) Row(children: [
                    Expanded(child: _summaryTile(Icons.today_rounded,
                      'Assigned this date',
                      day == null ? 'No reading' : '${day.passages.length} readings')),
                    const SizedBox(width: 12),
                    Expanded(child: _summaryTile(Icons.local_fire_department_outlined,
                      'Reading streak', 'Awaiting tracking')),
                    const SizedBox(width: 12),
                    Expanded(child: _summaryTile(Icons.event_available_outlined,
                      'Year plan', '365 dated readings')),
                  ]) else Column(children: [
                    _summaryTile(Icons.today_rounded, 'Assigned this date',
                      day == null ? 'No reading' : '${day.passages.length} readings'),
                    const SizedBox(height: 8),
                    _summaryTile(Icons.local_fire_department_outlined,
                      'Reading streak', 'Awaiting tracking'),
                  ]),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(17)),
                    child: Row(children: [
                      const Icon(Icons.info_outline_rounded,
                        color: AppColors.primary),
                      const SizedBox(width: 12),
                      Expanded(child: Text(
                        'Complete every assigned chapter on its scheduled day '
                        'to earn that day’s streak. Reading progress will appear '
                        'when tracking is connected.',
                        style: const TextStyle(color: AppColors.navy,
                          fontSize: 12.5, height: 1.45))),
                    ]),
                  ),
                  const SizedBox(height: 18),
                  if (desktop) Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 6, child: _assignment(day, isToday)),
                      const SizedBox(width: 18),
                      Expanded(flex: 4, child: Column(children: [
                        _calendar(),
                        const SizedBox(height: 16),
                        _upNext(nextDate, nextDay),
                      ])),
                    ],
                  ) else Column(children: [
                    _assignment(day, isToday),
                    const SizedBox(height: 16),
                    _calendar(),
                    const SizedBox(height: 16),
                    _upNext(nextDate, nextDay),
                  ]),
                  const SizedBox(height: 18),
                  _card(child: Row(children: [
                    const Icon(Icons.lock_clock_outlined,
                      color: AppColors.primary),
                    const SizedBox(width: 12),
                    const Expanded(child: Text(
                      'Chapter completion, progress, and streaks will be '
                      'available when the Bible plan database is connected. '
                      'Opening a chapter does not mark it read.',
                      style: TextStyle(color: AppColors.mutedText,
                        fontSize: 12.5, height: 1.5))),
                  ])),
                ],
              ),
            ));
          });
        },
      ),
    );
  }

  Widget _upNext(DateTime date, PlanDay? day) => _card(child: InkWell(
    onTap: () => setState(() => _selected = date),
    child: Row(children: [
      const Icon(Icons.event_note_outlined, color: AppColors.primary),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Next · ${shortManilaDate(date)}',
            style: const TextStyle(color: AppColors.navy,
              fontWeight: FontWeight.w700)),
          const SizedBox(height: 3),
          Text(day?.sourceReading ?? 'No reading assigned',
            style: const TextStyle(color: AppColors.mutedText,
              fontSize: 12)),
        ])),
      const Icon(Icons.chevron_right_rounded, color: AppColors.primary),
    ]),
  ));
}

class _PlanPassageReader extends StatefulWidget {
  final PlanPassage passage;
  final DevotionalRepository repository;

  const _PlanPassageReader({
    required this.passage,
    required this.repository,
  });

  @override
  State<_PlanPassageReader> createState() => _PlanPassageReaderState();
}

class _PlanPassageReaderState extends State<_PlanPassageReader> {
  final BibleProvider _provider = StructuredBibleProvider.shared;
  String _translationId = 'ASV';
  late Future<BiblePassage> _passage;
  List<BibleTranslation> _translations = const [];
  List<BibleTextHighlight> _highlights = const [];

  @override
  void initState() {
    super.initState();
    _load();
    _loadTranslations();
  }

  void _load() {
    _highlights = const [];
    _passage = Future<BiblePassage>.sync(() async {
      final passage = await _provider.getPassage(
        reference: widget.passage.reference,
        translationId: _translationId,
      );
      try {
        final highlights = await widget.repository.listBibleHighlights(
          translationId: passage.translation.id,
          passageKey: passage.normalizedReference,
        );
        if (mounted) setState(() => _highlights = highlights);
      } catch (_) {
        // Scripture remains readable if the private highlight store is offline.
      }
      return passage;
    });
  }

  List<InlineSpan> _highlightedText(BiblePassage passage) {
    final text = passage.text;
    final spans = <InlineSpan>[];
    final valid = _highlights.where((item) =>
      item.startOffset >= 0 && item.endOffset <= text.length &&
      item.endOffset > item.startOffset &&
      text.substring(item.startOffset, item.endOffset) == item.selectedText,
    ).toList()..sort((a, b) => a.startOffset.compareTo(b.startOffset));
    var cursor = 0;
    for (final item in valid) {
      if (item.startOffset < cursor) continue;
      if (item.startOffset > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, item.startOffset)));
      }
      spans.add(TextSpan(
        text: text.substring(item.startOffset, item.endOffset),
        style: TextStyle(backgroundColor: Color(int.parse(
          'FF${item.color.hex.substring(1)}', radix: 16,
        ))),
      ));
      cursor = item.endOffset;
    }
    if (cursor < text.length) spans.add(TextSpan(text: text.substring(cursor)));
    return spans;
  }

  Future<void> _saveHighlight(
    BiblePassage passage, TextSelection selection, HighlightColor color,
  ) async {
    final start = selection.start;
    final end = selection.end;
    if (start < 0 || end <= start || end > passage.text.length) return;
    try {
      final saved = await widget.repository.saveBibleHighlight(
        translationId: passage.translation.id,
        passageKey: passage.normalizedReference,
        startOffset: start,
        endOffset: end,
        color: color,
        selectedText: passage.text.substring(start, end),
      );
      if (!mounted) return;
      setState(() => _highlights = [
        ..._highlights.where((item) =>
          item.startOffset != saved.startOffset ||
          item.endOffset != saved.endOffset),
        saved,
      ]);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Highlight could not be saved. Try again.'),
      ));
    }
  }

  Future<void> _removeHighlight(TextSelection selection) async {
    final overlaps = _highlights.where((item) =>
      item.startOffset < selection.end &&
      item.endOffset > selection.start,
    ).toList();
    if (overlaps.isEmpty) return;
    try {
      await widget.repository.deleteBibleHighlights(
        ids: overlaps.map((item) => item.id).toList(),
      );
      if (!mounted) return;
      final removed = overlaps.map((item) => item.id).toSet();
      setState(() => _highlights = _highlights
        .where((item) => !removed.contains(item.id)).toList());
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Highlight could not be removed. Try again.'),
      ));
    }
  }

  Future<void> _loadTranslations() async {
    try {
      final translations = await _provider.loadTranslations();
      if (mounted) setState(() => _translations = translations);
    } catch (_) {
      // ASV remains available as the reader's fallback translation.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _readingAppBar(),
      body: Center(child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 850),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
          child: Column(children: [
            Align(alignment: Alignment.centerLeft, child: TextButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_rounded, size: 17),
              label: const Text('Back to reading plan'),
            )),
            const SizedBox(height: 5),
            Row(children: [
              Expanded(child: Text(widget.passage.reference,
                style: GoogleFonts.lora(color: AppColors.navy,
                  fontSize: 27, fontWeight: FontWeight.w700))),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border)),
                child: DropdownButtonHideUnderline(child: DropdownButton<String>(
                  value: _translationId,
                  items: [
                    if (_translations.isEmpty)
                      const DropdownMenuItem(value: 'ASV', child: Text('ASV')),
                    for (final item in _translations)
                      DropdownMenuItem(value: item.id, child: Text(item.id)),
                  ],
                  onChanged: (id) {
                    if (id == null) return;
                    setState(() {
                      _translationId = id;
                      _load();
                    });
                  },
                )),
              ),
            ]),
            const SizedBox(height: 6),
            const Align(alignment: Alignment.centerLeft, child: Text(
              'Select text to highlight a verse.',
              style: TextStyle(color: AppColors.mutedText, fontSize: 12))),
            const SizedBox(height: 14),
            Expanded(child: Card(
              margin: EdgeInsets.zero,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(19),
                side: const BorderSide(color: AppColors.border)),
              color: AppColors.white,
              child: FutureBuilder<BiblePassage>(
                future: _passage,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    if (snapshot.hasError) {
                      return Center(child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('Passage unavailable.'),
                          const SizedBox(height: 10),
                          TextButton(onPressed: () => setState(_load),
                            child: const Text('Retry')),
                        ],
                      ));
                    }
                    return const Center(child: CircularProgressIndicator());
                  }
                  return Scrollbar(child: SingleChildScrollView(
                    padding: const EdgeInsets.all(26),
                    child: SelectableText.rich(
                      TextSpan(children: _highlightedText(snapshot.data!)),
                      style: GoogleFonts.lora(
                        color: AppColors.navy,
                        fontSize: 18,
                        height: 1.7,
                      ),
                      textAlign: TextAlign.justify,
                      contextMenuBuilder: (context, editable) {
                        final selection = editable.textEditingValue.selection;
                        return AdaptiveTextSelectionToolbar.buttonItems(
                          anchors: editable.contextMenuAnchors,
                          buttonItems: [
                            ...editable.contextMenuButtonItems,
                            if (selection.isValid && !selection.isCollapsed)
                              for (final color in HighlightColor.values)
                                ContextMenuButtonItem(
                                  label: 'Highlight ${color.label}',
                                  onPressed: () {
                                    ContextMenuController.removeAny();
                                    _saveHighlight(
                                      snapshot.data!, selection, color,
                                    );
                                  },
                                ),
                            if (_highlights.any((item) =>
                                item.startOffset < selection.end &&
                                item.endOffset > selection.start))
                              ContextMenuButtonItem(
                                label: 'Remove highlight',
                                onPressed: () {
                                  ContextMenuController.removeAny();
                                  _removeHighlight(selection);
                                },
                              ),
                          ],
                        );
                      },
                    ),
                  ));
                },
              ),
            )),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(12)),
              child: const Row(children: [
                Icon(Icons.info_outline_rounded,
                  color: AppColors.primary, size: 19),
                SizedBox(width: 9),
                Expanded(child: Text(
                  'Bible reading and devotion are tracked separately. '
                  'Opening this chapter does not mark it read.',
                  style: TextStyle(color: AppColors.navy,
                    fontSize: 12, height: 1.4))),
              ]),
            ),
            const SizedBox(height: 10),
            SizedBox(width: double.infinity, child: FilledButton.icon(
              onPressed: null,
              icon: const Icon(Icons.check_rounded),
              label: const Text('Mark chapter read · tracking coming soon'),
            )),
          ]),
        ),
      )),
    );
  }
}
