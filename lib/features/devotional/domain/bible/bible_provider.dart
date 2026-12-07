class BibleTranslation {
  final String id;
  final String name;
  final String language;
  final String licenseLabel;

  const BibleTranslation({
    required this.id,
    required this.name,
    this.language = 'English',
    required this.licenseLabel,
  });
}

class BibleBook {
  final String id;
  final String name;
  final int chapterCount;

  const BibleBook({required this.id, required this.name, this.chapterCount = 0});
}

class BibleVerse {
  final int number;
  final String text;

  const BibleVerse({required this.number, required this.text});
}

class BibleSectionHeading {
  final int verseNumber;
  final String title;

  const BibleSectionHeading({required this.verseNumber, required this.title});
}

class BibleChapter {
  final String bookId;
  final String bookName;
  final int number;
  final BibleTranslation translation;
  final List<BibleVerse> verses;
  final List<String> titles;
  final List<BibleSectionHeading> fallbackHeadings;
  final String formattedText;
  final String sourceLabel;

  const BibleChapter({
    required this.bookId,
    required this.bookName,
    required this.number,
    required this.translation,
    required this.verses,
    this.titles = const [],
    this.fallbackHeadings = const [],
    this.formattedText = '',
    required this.sourceLabel,
  });
}

class BiblePassage {
  final String reference;
  final String normalizedReference;
  final BibleTranslation translation;
  final String text;
  final String sourceLabel;
  final String? bookId;
  final int? chapterNumber;

  const BiblePassage({
    required this.reference,
    required this.normalizedReference,
    required this.translation,
    required this.text,
    required this.sourceLabel,
    this.bookId,
    this.chapterNumber,
  });
}

enum BibleFailureKind {
  unsupportedTranslation,
  missingPassage,
  invalidReference,
  network,
  unknown,
}

class BibleProviderException implements Exception {
  final BibleFailureKind kind;
  final String message;

  const BibleProviderException(this.kind, this.message);

  @override
  String toString() => message;
}

abstract class BibleProvider {
  List<BibleTranslation> get supportedTranslations;

  Future<List<BibleTranslation>> loadTranslations();

  Future<List<BibleBook>> getBooks({required String translationId});

  Future<List<int>> getChapters({
    required String translationId,
    required String bookId,
  });

  Future<BibleChapter> getChapter({
    required String translationId,
    required String bookId,
    required int chapter,
  });

  Future<BiblePassage> getPassage({
    required String reference,
    required String translationId,
  });
}
