import 'bible_provider.dart';

/// Renders the source's chapter content in reading order. Paragraph and poetry
/// boundaries come from the provider's line_break, lineBreak, and poem fields.
/// The returned string is also the selection/highlight offset coordinate space.
String formatStructuredBibleContent(
  Iterable<Object?> blocks, {
  Set<int>? verseNumbers,
  bool includeHeadings = true,
}) {
  final output = StringBuffer();
  var pendingBreak = 0;
  var hasVerse = false;
  var atLineStart = true;

  void writeBreak(int lines) {
    if (output.isEmpty) return;
    pendingBreak = lines > pendingBreak ? lines : pendingBreak;
  }

  void flushBreak({bool spaceIfNone = false}) {
    if (pendingBreak > 0) {
      output.write('\n' * pendingBreak);
      atLineStart = true;
      pendingBreak = 0;
    } else if (spaceIfNone && !atLineStart) {
      output.write(' ');
    }
  }

  for (final rawBlock in blocks) {
    if (rawBlock is! Map<String, dynamic>) continue;
    final type = rawBlock['type'];
    if (type == 'line_break') {
      writeBreak(rawBlock['paragraph'] == 'm' ? 1 : 2);
      continue;
    }
    if (type == 'heading' || type == 'hebrew_subtitle') {
      if (!includeHeadings || verseNumbers != null) continue;
      final content = rawBlock['content'];
      if (content is! List) continue;
      final heading = content.map((part) {
        if (part is String) return part;
        if (part is Map<String, dynamic> && part['text'] is String) {
          return part['text'] as String;
        }
        return '';
      }).join().trim();
      if (heading.isEmpty) continue;
      writeBreak(2);
      flushBreak();
      output.write(heading);
      atLineStart = false;
      writeBreak(2);
      continue;
    }
    if (type != 'verse' || rawBlock['number'] is! int) continue;
    final number = rawBlock['number'] as int;
    if (verseNumbers != null && !verseNumbers.contains(number)) continue;
    final content = rawBlock['content'];
    if (content is! List) continue;
    if (includeHeadings && verseNumbers == null) {
      for (final part in content) {
        if (part is! Map<String, dynamic> || part['heading'] is! String) {
          continue;
        }
        final heading = (part['heading'] as String).trim();
        if (heading.isEmpty) continue;
        writeBreak(2);
        flushBreak();
        output.write(heading);
        atLineStart = false;
        writeBreak(2);
      }
    }
    final firstIsPoetry = content.isNotEmpty &&
        content.first is Map<String, dynamic> &&
        (content.first as Map<String, dynamic>)['poem'] is int;
    if (hasVerse && firstIsPoetry && pendingBreak == 0) writeBreak(1);
    flushBreak(spaceIfNone: hasVerse);
    output.write('$number\u00A0');
    if (firstIsPoetry) {
      final level = (content.first as Map<String, dynamic>)['poem'] as int;
      output.write('  ' * level.clamp(0, 6).toInt());
    }
    hasVerse = true;
    atLineStart = false;
    for (final part in content) {
      if (part is String) {
        flushBreak();
        output.write(part);
        atLineStart = false;
      } else if (part is Map<String, dynamic>) {
        if (part['lineBreak'] == true) {
          writeBreak(part['paragraph'] == null ? 1 : 2);
          continue;
        }
        final text = part['text'];
        if (text is! String) continue;
        flushBreak();
        final indent = part['poem'];
        if (indent is int && atLineStart) {
          output.write('  ' * indent.clamp(0, 6).toInt());
        }
        output.write(text);
        atLineStart = false;
      }
    }
  }
  return output.toString().trimRight();
}

/// Keeps verses in reading order without turning each one into a list item.
/// Legacy helper for providers that supply only verse text.
String formatBibleVerses(Iterable<BibleVerse> verses) {
  final result = StringBuffer();
  var first = true;
  var previousEndedWithBreak = false;
  for (final verse in verses) {
    final source = verse.text.replaceAll('\r\n', '\n');
    final startsWithBreak = RegExp(r'^\s*\n').hasMatch(source);
    final clean = source.trim();
    if (clean.isEmpty) continue;
    if (!first) {
      result.write(startsWithBreak || previousEndedWithBreak ? '\n\n' : ' ');
    }
    result.write('${verse.number}\u00A0$clean');
    previousEndedWithBreak = source.trimRight().length < source.length &&
        source.substring(source.trimRight().length).contains('\n');
    first = false;
  }
  return result.toString();
}
