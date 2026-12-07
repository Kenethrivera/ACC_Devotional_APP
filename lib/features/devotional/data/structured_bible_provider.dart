import 'dart:async';
import 'dart:convert';

import 'bible_http_transport_io.dart'
    if (dart.library.html) 'bible_http_transport_web.dart' as transport;
import '../domain/bible/bible_provider.dart';
import '../domain/bible/bible_text_formatter.dart';

/// Free Use Bible API chapters retain the source's paragraph and poetry data.
class StructuredBibleProvider implements BibleProvider {
  StructuredBibleProvider();

  static final StructuredBibleProvider shared = StructuredBibleProvider();
  static const _host = 'bible.helloao.org';
  static const _source = 'Free Use Bible API';
  static const _timeout = Duration(seconds: 20);
  static final _reference = RegExp(
    r"^([1-3]?\s*[A-Za-z][A-Za-z .'-]*)\s+(\d+)(?::(\d+(?:-\d+)?(?:,\d+(?:-\d+)?)*))?$",
  );
  static final _safeId = RegExp(r'^[a-z0-9_-]+$');
  static final _safeBook = RegExp(r'^[A-Z0-9]{3}$');
  static const _fallback = <BibleTranslation>[
    BibleTranslation(id: 'ASV', name: 'American Standard Version (1901)',
        licenseLabel: 'Public Domain'),
    BibleTranslation(id: 'WEB', name: 'World English Bible',
        licenseLabel: 'Public Domain'),
    BibleTranslation(id: 'TAGALOG', name: 'Ang Dating Biblia',
        language: 'Tagalog', licenseLabel: 'Public Domain'),
  ];
  final Map<String, String> _remoteIds = {
    'ASV': 'eng_asv',
    'WEB': 'eng_web',
    'TAGALOG': 'tgl_wp',
    'KJV': 'eng_kjv',
    'BSB': 'BSB',
    'BBE': 'eng_bbe',
    'DARBY': 'eng_dby',
    'DRA': 'eng_dra',
  };
  List<BibleTranslation>? _translations;
  Future<List<BibleTranslation>>? _catalogRequest;
  final _passages = <String, Future<BiblePassage>>{};
  final _books = <String, Future<List<BibleBook>>>{};
  final _chapters = <String, Future<_LoadedChapter>>{};

  @override
  List<BibleTranslation> get supportedTranslations => _translations ?? _fallback;

  @override
  Future<List<BibleTranslation>> loadTranslations() async {
    if (_translations != null) return _translations!;
    if (_catalogRequest != null) return _catalogRequest!;
    final request = _loadCatalog();
    _catalogRequest = request;
    try {
      _translations = await request;
      return _translations!;
    } finally {
      _catalogRequest = null;
    }
  }

  Future<List<BibleTranslation>> _loadCatalog() async {
    final data = await _request('/api/available_translations.json');
    final rows = data['translations'];
    if (rows is! List) throw _invalidResponse();
    final result = <BibleTranslation>[];
    for (final row in rows) {
      if (row is! Map<String, dynamic>) continue;
      final remoteId = row['id'];
      final name = row['name'];
      final license = row['license'];
      final language = row['language'];
      if (remoteId is! String || name is! String ||
          !_safeId.hasMatch(remoteId.toLowerCase()) ||
          license is! Map<String, dynamic> ||
          license['publicDomain'] != true ||
          (language != 'eng' && language != 'tgl')) continue;
      final id = _displayId(remoteId);
      _remoteIds[id] = remoteId;
      result.add(BibleTranslation(
        id: id, name: name,
        language: language == 'tgl' ? 'Tagalog' : 'English',
        licenseLabel: 'Public Domain',
      ));
    }
    if (result.isEmpty) throw _invalidResponse();
    result.sort((a, b) {
      final languageOrder = a.language.compareTo(b.language);
      return languageOrder != 0 ? languageOrder :
          a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
    return List<BibleTranslation>.unmodifiable(result);
  }

  String _displayId(String remoteId) {
    switch (remoteId) {
      case 'eng_asv': return 'ASV';
      case 'eng_web': return 'WEB';
      case 'tgl_wp': return 'TAGALOG';
      case 'eng_kjv': return 'KJV';
      case 'eng_bbe': return 'BBE';
      case 'eng_dby': return 'DARBY';
      case 'eng_dra': return 'DRA';
      default: return remoteId.toUpperCase();
    }
  }

  String _remoteId(String id) => _remoteIds[id] ?? id.toLowerCase();

  String _translationId(String value) {
    final id = value.trim().toUpperCase();
    if (!_safeId.hasMatch(id.toLowerCase()) ||
        (_translations != null &&
            !_translations!.any((translation) => translation.id == id))) {
      throw const BibleProviderException(
        BibleFailureKind.unsupportedTranslation,
        'This Bible translation is no longer available.',
      );
    }
    return id;
  }

  String _bookId(String value) {
    final id = value.trim().toUpperCase();
    if (!_safeBook.hasMatch(id)) {
      throw const BibleProviderException(
        BibleFailureKind.invalidReference, 'Choose a valid Bible book.',
      );
    }
    return id;
  }

  @override
  Future<List<BibleBook>> getBooks({required String translationId}) {
    final id = _translationId(translationId);
    return _cached(_books, id, () async {
      final data = await _request('/api/${_remoteId(id)}/books.json');
      final rows = data['books'];
      if (rows is! List || rows.isEmpty) throw _invalidResponse();
      final result = <BibleBook>[];
      for (final row in rows) {
        if (row is! Map<String, dynamic> ||
            row['id'] is! String || row['commonName'] is! String ||
            row['numberOfChapters'] is! int) throw _invalidResponse();
        result.add(BibleBook(
          id: row['id'] as String,
          name: row['commonName'] as String,
          chapterCount: row['numberOfChapters'] as int,
        ));
      }
      return List<BibleBook>.unmodifiable(result);
    });
  }

  @override
  Future<List<int>> getChapters({
    required String translationId, required String bookId,
  }) async {
    final id = _translationId(translationId);
    final book = _bookId(bookId);
    final books = await getBooks(translationId: id);
    for (final entry in books) {
      if (entry.id == book && entry.chapterCount > 0) {
        return List<int>.unmodifiable([
          for (var number = 1; number <= entry.chapterCount; number++) number,
        ]);
      }
    }
    throw const BibleProviderException(
      BibleFailureKind.missingPassage,
      'This book is not available in the selected translation.',
    );
  }

  @override
  Future<BibleChapter> getChapter({
    required String translationId, required String bookId,
    required int chapter,
  }) async {
    final loaded = await _loadChapter(
      translationId: translationId, bookId: bookId, chapter: chapter,
    );
    if (loaded.chapter.translation.id != 'ASV' ||
        loaded.content.any((block) => block is Map<String, dynamic> &&
            (block['type'] == 'heading' ||
                block['type'] == 'hebrew_subtitle'))) {
      return loaded.chapter;
    }
    try {
      final bsb = await _loadChapter(
        translationId: 'BSB', bookId: bookId, chapter: chapter,
      );
      final headings = _sectionHeadings(bsb.content);
      if (headings.isEmpty) return loaded.chapter;
      final original = loaded.chapter;
      return BibleChapter(
        bookId: original.bookId,
        bookName: original.bookName,
        number: original.number,
        translation: original.translation,
        verses: original.verses,
        titles: original.titles,
        fallbackHeadings: List<BibleSectionHeading>.unmodifiable(headings),
        formattedText: original.formattedText,
        sourceLabel: original.sourceLabel,
      );
    } on BibleProviderException {
      // The selected chapter remains readable if the heading source is offline.
      return loaded.chapter;
    }
  }

  List<BibleSectionHeading> _sectionHeadings(List<Object?> content) {
    final headings = <BibleSectionHeading>[];
    final pending = <String>[];
    for (final block in content) {
      if (block is! Map<String, dynamic>) continue;
      if (block['type'] == 'heading' && block['content'] is List) {
        final title = (block['content'] as List)
            .whereType<String>().join().trim();
        if (title.isNotEmpty) pending.add(title);
      } else if (block['type'] == 'verse' && block['number'] is int) {
        final verseNumber = block['number'] as int;
        for (final title in pending) {
          headings.add(BibleSectionHeading(
            verseNumber: verseNumber, title: title,
          ));
        }
        pending.clear();
      }
    }
    return headings;
  }

  Future<_LoadedChapter> _loadChapter({
    required String translationId, required String bookId,
    required int chapter,
  }) {
    final id = _translationId(translationId);
    final book = _bookId(bookId);
    if (chapter < 1) {
      throw const BibleProviderException(
        BibleFailureKind.invalidReference,
        'Choose a chapter number greater than zero.',
      );
    }
    return _cached(_chapters, '$id:$book:$chapter', () async {
      final data = await _request('/api/${_remoteId(id)}/$book/$chapter.json');
      final bookData = data['book'];
      final chapterData = data['chapter'];
      if (bookData is! Map<String, dynamic> || bookData['id'] != book ||
          bookData['commonName'] is! String ||
          chapterData is! Map<String, dynamic> ||
          chapterData['number'] != chapter || chapterData['content'] is! List) {
        throw _invalidResponse();
      }
      final content = List<Object?>.unmodifiable(chapterData['content'] as List);
      final verses = <BibleVerse>[];
      for (final row in content) {
        if (row is! Map<String, dynamic> || row['type'] != 'verse') continue;
        if (row['number'] is! int || row['content'] is! List) {
          throw _invalidResponse();
        }
        final parts = row['content'] as List;
        final plain = StringBuffer();
        for (final part in parts) {
          if (part is String) plain.write(part);
          if (part is Map<String, dynamic>) {
            if (part['text'] is String) plain.write(part['text'] as String);
            if (part['lineBreak'] == true) plain.write('\n');
          }
        }
        verses.add(BibleVerse(
          number: row['number'] as int, text: plain.toString().trim(),
        ));
      }
      if (verses.isEmpty) throw _invalidResponse();
      final titles = <String>[];
      final bodyContent = <Object?>[];
      var reachedFirstVerse = false;
      for (final block in content) {
        if (block is Map<String, dynamic>) {
          if (block['type'] == 'verse') reachedFirstVerse = true;
          if (!reachedFirstVerse &&
              (block['type'] == 'heading' ||
                  block['type'] == 'hebrew_subtitle') &&
              block['content'] is List) {
            final title = (block['content'] as List).map((part) {
              if (part is String) return part;
              if (part is Map<String, dynamic> && part['text'] is String) {
                return part['text'] as String;
              }
              return '';
            }).join().trim();
            if (title.isNotEmpty) titles.add(title);
            continue;
          }
        }
        bodyContent.add(block);
      }
      final formattedText = formatStructuredBibleContent(bodyContent);
      if (formattedText.isEmpty) throw _invalidResponse();
      return _LoadedChapter(
        BibleChapter(
          bookId: book,
          bookName: bookData['commonName'] as String,
          number: chapter,
          translation: _translationFromResponse(data, id),
          verses: List<BibleVerse>.unmodifiable(verses),
          titles: List<String>.unmodifiable(titles),
          formattedText: formattedText,
          sourceLabel: _source,
        ),
        content,
      );
    });
  }

  @override
  Future<BiblePassage> getPassage({
    required String reference, required String translationId,
  }) {
    final clean = reference.trim();
    final match = _reference.firstMatch(clean);
    if (clean.length > 120 || match == null) {
      throw const BibleProviderException(
        BibleFailureKind.invalidReference,
        'Use a Bible reference such as John 3:16 or John 3.',
      );
    }
    final id = _translationId(translationId);
    final key = '$id:${_normalizeReference(clean)}';
    return _cached(_passages, key, () async {
      // Devotional references use English book names for every translation.
      final books = await getBooks(translationId: 'ASV');
      final requestedBook = _normalizeBookName(match.group(1)!);
      BibleBook? book;
      for (final entry in books) {
        if (_normalizeBookName(entry.name) == requestedBook) {
          book = entry;
          break;
        }
      }
      if (book == null) {
        throw const BibleProviderException(
          BibleFailureKind.invalidReference,
          'This Bible book was not found. Check the Scripture reference.',
        );
      }
      final chapterNumber = int.parse(match.group(2)!);
      final loaded = await _loadChapter(
        translationId: id, bookId: book.id, chapter: chapterNumber,
      );
      final spec = match.group(3);
      final selected = spec == null ? null : _selectedVerses(spec);
      if (selected != null &&
          !selected.every((number) =>
              loaded.chapter.verses.any((verse) => verse.number == number))) {
        throw const BibleProviderException(
          BibleFailureKind.missingPassage,
          'This passage is not available in the selected translation.',
        );
      }
      final text = selected == null ? loaded.chapter.formattedText :
          formatStructuredBibleContent(
            loaded.content, verseNumbers: selected, includeHeadings: false,
          );
      if (text.isEmpty) throw _invalidResponse();
      final canonical = '${book.name} $chapterNumber${spec == null ? '' : ':$spec'}';
      return BiblePassage(
        reference: canonical,
        normalizedReference: _normalizeReference(canonical),
        translation: loaded.chapter.translation,
        text: text, sourceLabel: _source,
        bookId: book.id, chapterNumber: chapterNumber,
      );
    });
  }

  Set<int> _selectedVerses(String spec) {
    final selected = <int>{};
    for (final part in spec.split(',')) {
      final bounds = part.split('-');
      final start = int.parse(bounds.first);
      final end = bounds.length == 2 ? int.parse(bounds.last) : start;
      if (start < 1 || end < start || end - start > 200) {
        throw const BibleProviderException(
          BibleFailureKind.invalidReference,
          'Check the verse numbers in the Scripture reference.',
        );
      }
      for (var number = start; number <= end; number++) {
        selected.add(number);
      }
    }
    return selected;
  }

  String _normalizeBookName(String value) {
    final name = value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
    if (name == 'psalm') return 'psalms';
    if (name == 'song of solomon') return 'song of songs';
    return name;
  }

  String _normalizeReference(String value) => value.trim().toLowerCase()
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAll(RegExp(r'\s*:\s*'), ':')
      .replaceAll(RegExp(r'\s*-\s*'), '-');

  BibleTranslation _translationFromResponse(
      Map<String, dynamic> data, String id) {
    final metadata = data['translation'];
    if (metadata is! Map<String, dynamic> ||
        metadata['id'] != _remoteId(id) ||
        metadata['license'] is! Map<String, dynamic> ||
        (metadata['license'] as Map<String, dynamic>)['publicDomain'] != true) {
      throw _invalidResponse();
    }
    for (final translation in supportedTranslations) {
      if (translation.id == id) return translation;
    }
    return BibleTranslation(
      id: id,
      name: metadata['name'] is String ? metadata['name'] as String : id,
      language: metadata['language'] == 'tgl' ? 'Tagalog' : 'English',
      licenseLabel: 'Public Domain',
    );
  }

  Future<T> _cached<T>(
      Map<String, Future<T>> cache, String key, Future<T> Function() fetch) async {
    final current = cache[key];
    if (current != null) return current;
    final request = fetch();
    cache[key] = request;
    try {
      return await request;
    } catch (_) {
      cache.remove(key);
      rethrow;
    }
  }

  Future<Map<String, dynamic>> _request(String path) async {
    late String response;
    try {
      response = await transport.fetchBibleText(Uri.https(_host, path))
          .timeout(_timeout);
    } on TimeoutException {
      throw const BibleProviderException(
        BibleFailureKind.network, 'The Bible service timed out. Please try again.',
      );
    } catch (_) {
      throw const BibleProviderException(
        BibleFailureKind.network,
        'Unable to reach the Bible service. Check your connection and retry.',
      );
    }
    try {
      final decoded = jsonDecode(response);
      if (decoded is! Map<String, dynamic> || decoded['error'] != null) {
        throw _invalidResponse();
      }
      return decoded;
    } on FormatException {
      throw _invalidResponse();
    }
  }

  BibleProviderException _invalidResponse() => const BibleProviderException(
    BibleFailureKind.unknown,
    'The Bible service returned an unexpected response. Please retry.',
  );
}

class _LoadedChapter {
  final BibleChapter chapter;
  final List<Object?> content;
  const _LoadedChapter(this.chapter, this.content);
}
