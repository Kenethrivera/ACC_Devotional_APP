import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_theme.dart';
import '../../dashboard/presentation/widgets/dashboard_date_utils.dart';
import '../domain/reading_plan.dart';

class BiblePlanDashboardCard extends StatefulWidget {
  final VoidCallback onOpen;

  const BiblePlanDashboardCard({super.key, required this.onOpen});

  @override
  State<BiblePlanDashboardCard> createState() => _BiblePlanDashboardCardState();
}

class _BiblePlanDashboardCardState extends State<BiblePlanDashboardCard> {
  late Future<ReadingPlan> _schedule;

  @override
  void initState() {
    super.initState();
    _schedule = ReadingPlan.load();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
        boxShadow: const [BoxShadow(color: Color(0x11102F4E),
          blurRadius: 18, offset: Offset(0, 6))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.auto_stories_rounded,
                  color: AppColors.primary, size: 23),
              ),
              const SizedBox(width: 10),
              Expanded(child: Text('Bible Reading Plan', style: GoogleFonts.lora(
                fontSize: 21, fontWeight: FontWeight.w700,
                color: AppColors.navy,
              ))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                decoration: BoxDecoration(color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(20)),
                child: const Text('BIBLE IN A YEAR', style: TextStyle(
                  color: AppColors.primary, fontSize: 9,
                  fontWeight: FontWeight.w800, letterSpacing: 0.6)),
              ),
            ]),
            const SizedBox(height: 16),
            FutureBuilder<ReadingPlan>(
              future: _schedule,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  final missingAsset = snapshot.error.toString().contains(
                    'Unable to load asset',
                  );
                  return Text(missingAsset
                    ? 'Schedule asset unavailable. Stop and relaunch Flutter.'
                    : 'Today’s reading could not be loaded.');
                }
                if (!snapshot.hasData) {
                  return const LinearProgressIndicator();
                }
                final today = snapshot.data!.forDate(manilaNow());
                return Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('TODAY’S ASSIGNMENT', style: TextStyle(
                      color: AppColors.mutedText, fontSize: 10,
                      fontWeight: FontWeight.w800, letterSpacing: 1.1)),
                    const SizedBox(height: 4),
                    Text(today?.sourceReading ?? 'No reading assigned today',
                      style: GoogleFonts.lora(color: AppColors.navy,
                        fontSize: 18, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(today == null ? 'The schedule has no February 29 reading.'
                      : '${today.passages.length} assigned readings · '
                        'Read them on their scheduled date',
                      style: const TextStyle(color: AppColors.mutedText,
                        fontSize: 12)),
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(10)),
              child: const Row(children: [
                Icon(Icons.schedule_rounded, color: AppColors.primary, size: 17),
                SizedBox(width: 8),
                Expanded(child: Text('Progress and streaks will appear when '
                  'tracking is connected.', style: TextStyle(
                    color: AppColors.navy, fontSize: 11.5))),
              ]),
            ),
            const SizedBox(height: 14),
            SizedBox(width: double.infinity, child: FilledButton.icon(
              onPressed: widget.onOpen,
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: const Text('Open reading plan'),
            )),
          ],
        ),
      ),
    );
  }
}
