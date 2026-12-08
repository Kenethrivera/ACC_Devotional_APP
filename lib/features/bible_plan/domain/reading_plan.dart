import 'dart:convert';

import 'package:flutter/services.dart';

/// The dated, chronological schedule supplied by the project owner.
/// Dates repeat each calendar year; February 29 has no assignment.
class ReadingPlan {
  final Map<String, PlanDay> _days;

  ReadingPlan._(this._days);

  static Future<ReadingPlan> load() async {
    final json = jsonDecode(await rootBundle.loadString(
      'asset/data/bible_in_a_year.json',
    ));
    if (json is! Map<String, dynamic> || json['days'] is! List) {
      throw const FormatException('Invalid Bible reading schedule.');
    }
    final days = <String, PlanDay>{};
    for (final raw in json['days'] as List) {
      if (raw is! Map<String, dynamic> ||
          raw['month'] is! int || raw['day'] is! int ||
          raw['reading'] is! String) {
        throw const FormatException('Invalid Bible reading day.');
      }
      final month = raw['month'] as int;
      final day = raw['day'] as int;
      final reading = raw['reading'] as String;
      final key = '$month-$day';
      if (days.containsKey(key)) {
        throw const FormatException('Duplicate Bible reading day.');
      }
      days[key] = PlanDay(
        month: month,
        day: day,
        sourceReading: reading,
        passages: _expandReading(reading),
      );
    }
    if (days.length != 365) {
      throw const FormatException('Incomplete Bible reading schedule.');
    }
    return ReadingPlan._(Map.unmodifiable(days));
  }

  PlanDay? forDate(DateTime date) => _days['${date.month}-${date.day}'];

  static List<PlanPassage> _expandReading(String reading) {
    final result = <PlanPassage>[];
    String? currentBook;
    for (final group in reading.split(';')) {
      for (final untrimmed in group.split(',')) {
        final part = untrimmed.trim();
        if (part.isEmpty) continue;
        final full = RegExp(
          r'^(.+?)\s+(\d+)(?::(\d+)-(\d+))?(?:-(\d+))?$',
        ).firstMatch(part);
        final short = RegExp(r'^(\d+)(?::(\d+)-(\d+))?(?:-(\d+))?$')
            .firstMatch(part);
        String book;
        int chapter;
        int? firstVerse;
        int? lastVerse;
        int? lastChapter;
        if (full != null) {
          book = full.group(1)!;
          currentBook = book;
          chapter = int.parse(full.group(2)!);
          firstVerse = int.tryParse(full.group(3) ?? '');
          lastVerse = int.tryParse(full.group(4) ?? '');
          lastChapter = int.tryParse(full.group(5) ?? '');
        } else if (short != null && currentBook != null) {
          book = currentBook;
          chapter = int.parse(short.group(1)!);
          firstVerse = int.tryParse(short.group(2) ?? '');
          lastVerse = int.tryParse(short.group(3) ?? '');
          lastChapter = int.tryParse(short.group(4) ?? '');
        } else if (RegExp(r'^[1-3]?\s*[A-Za-z ]+$').hasMatch(part)) {
          book = part;
          currentBook = book;
          chapter = 1; // Single-chapter books, e.g. Philemon and Jude.
        } else {
          throw FormatException('Unsupported Bible reading: $part');
        }
        if (firstVerse != null) {
          result.add(PlanPassage(
            reference: '$book $chapter:$firstVerse-$lastVerse',
          ));
        } else {
          for (var number = chapter;
              number <= (lastChapter ?? chapter);
              number++) {
            result.add(PlanPassage(reference: '$book $number'));
          }
        }
      }
    }
    if (result.isEmpty) {
      throw FormatException('Empty Bible reading: $reading');
    }
    return List.unmodifiable(result);
  }
}

class PlanDay {
  final int month;
  final int day;
  final String sourceReading;
  final List<PlanPassage> passages;

  const PlanDay({
    required this.month,
    required this.day,
    required this.sourceReading,
    required this.passages,
  });
}

class PlanPassage {
  final String reference;

  const PlanPassage({required this.reference});
}
