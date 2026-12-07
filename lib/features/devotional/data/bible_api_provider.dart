import 'dart:async';
import 'dart:convert';

import 'bible_http_transport_io.dart'
    if (dart.library.html) 'bible_http_transport_web.dart' as transport;

import '../domain/bible/bible_provider.dart';
import '../domain/bible/bible_text_formatter.dart';

/// Legacy plain-text English and Tagalog Scripture from bible-api.com.
/// The shared instance caches successful public responses for this app session.
class BibleApiProvider implements BibleProvider {
  BibleApiProvider();

  static final BibleApiProvider shared = BibleApiProvider();

  static const _host = 'bible-api.com';
  static const _source = 'bible-api.com';
  static const _timeout = Duration(seconds: 12);
  static final _translationIdPattern = RegExp(r'^[a-z0-9-]+$');
  static final _bookIdPattern = RegExp(r'^[a-z0-9]{3}$');
  static final _referencePattern = RegExp(
    r"^[1-3]?\s*[A-Za-z][A-Za-z .'-]*\s+\d+(?::\d+(?:-\d+)?(?:,\d+(?:-\d+)?)?)?$",
  );

  static const _fallbackTranslations = <BibleTranslation>[
    BibleTranslation(
      id: 'ASV',
      name: 'American Standard Version (1901)',
      licenseLabel: 'Public Domain',
    ),
    BibleTranslation(
      id: 'WEB',
      name: 'World English Bible',
      licenseLabel: 'Public Domain; World English Bible is an eBible.org trademark',
    ),
    BibleTranslation(
      id: 'TAGALOG',
      name: 'Ang Dating Biblia',
      language: 'Tagalog',
      licenseLabel: 'Public Domain',
    ),
  ];

  List<BibleTranslation>? _translations;
  Future<List<BibleTranslation>>? _catalogRequest;
  final Map<String, Future<BiblePassage>> _passages = {};
  final Map<String, Future<List<BibleBook>>> _books = {};
  final Map<String, Future<List<int>>> _chapterLists = {};
  final Map<String, Future<BibleChapter>> _chapters = {};

  @override
  List<BibleTranslation> get supportedTranslations =>
      _translations ?? _fallbackTranslations;

  @override
  Future<List<BibleTranslation>> loadTranslations() async {
    final cached = _translations;
    if (cached != null) return cached;
    final pending = _catalogRequest;
    if (pending != null) return pending;

    final request = _fetchTranslations();
    _catalogRequest = request;
    try {
      final translations = await request;
      _translations = translations;
      return translations;
    } finally {
      _catalogRequest = null;
    }
  }

  Future<List<BibleTranslation>> _fetchTranslations() async {
    final data = await _request(Uri.https(_host, '/data'));
    final rows = data['translations'];
    if (rows is! List) throw _invalidResponse();
    final translations = <BibleTranslation>[];
    for (final row in rows) {
      if (row is! Map<String, dynamic>) throw _invalidResponse();
      final id = row['identifier'];
      final name = row['name'];
      final language = row['language'];
      final license = row['license'];
      if (id is! String ||
          name is! String ||
          language is! String ||
          license is! String ||
          !_translationIdPattern.hasMatch(id) ||
          name.trim().isEmpty ||
          license.trim().isEmpty) {
        throw _invalidResponse();
      }
      final isEnglish = language.toLowerCase().startsWith('english');
      final isTagalog = language.toLowerCase() == 'tagalog';
      if (!isEnglish && !isTagalog) continue;
      translations.add(BibleTranslation(
        id: id.toUpperCase(),
        name: name,
        language: language,
        licenseLabel: license,
      ));
    }
    if (translations.isEmpty) throw _invalidResponse();
    translations.sort((a, b) {
      final languageOrder = a.language.toLowerCase().compareTo(
        b.language.toLowerCase(),
      );
      return languageOrder != 0
          ? languageOrder
          : a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
    return List<BibleTranslation>.unmodifiable(translations);
  }

  @override
  Future<BiblePassage> getPassage({
    required String reference,
    required String translationId,
  }) {
    final cleanReference = reference.trim();
    if (cleanReference.length > 120 ||
        !_referencePattern.hasMatch(cleanReference)) {
      throw const BibleProviderException(
        BibleFailureKind.invalidReference,
        'Use a Bible reference such as John 3:16 or John 3.',
      );
    }
    final id = _checkedTranslationId(translationId);
    final key = '${id.toLowerCase()}:${_normalizeReference(cleanReference)}';
    return _cached(_passages, key, () async {
      final data = await _request(Uri.https(
        _host,
        '/$cleanReference',
        {'translation': id.toLowerCase()},
      ));
      final text = data['text'];
      final canonicalReference = data['reference'];
      if (text is! String ||
          text.trim().isEmpty ||
          canonicalReference is! String ||
          canonicalReference.trim().isEmpty) {
        throw _invalidResponse();
      }
      final translation = _translationFromResponse(data, id);
      final rows = data['verses'];
      if (rows is! List || rows.isEmpty ||
          rows.any((row) => row is! Map<String, dynamic> ||
              row['verse'] is! int || row['text'] is! String)) {
        throw _invalidResponse();
      }
      final first = rows.first as Map<String, dynamic>;
      final bookId = first['book_id'];
      final chapterNumber = first['chapter'];
      if (bookId is! String || chapterNumber is! int) throw _invalidResponse();
      final passageVerses = rows.map((row) {
        final verse = row as Map<String, dynamic>;
        return BibleVerse(number: verse['verse'] as int,
            text: verse['text'] as String);
      });
      return BiblePassage(
        reference: canonicalReference,
        normalizedReference: _normalizeReference(canonicalReference),
        translation: translation,
        text: formatBibleVerses(passageVerses),
        sourceLabel: _source,
        bookId: bookId.toUpperCase(),
        chapterNumber: chapterNumber,
      );
    });
  }

  @override
  Future<List<BibleBook>> getBooks({required String translationId}) {
    final id = _checkedTranslationId(translationId);
    return _cached(_books, id, () async {
      final data = await _request(Uri.https(_host, '/data/${id.toLowerCase()}'));
      final rows = data['books'];
      if (rows is! List || rows.isEmpty) throw _invalidResponse();
      final books = <BibleBook>[];
      for (final row in rows) {
        if (row is! Map<String, dynamic> ||
            row['id'] is! String ||
            row['name'] is! String) {
          throw _invalidResponse();
        }
        books.add(BibleBook(id: row['id'] as String, name: row['name'] as String));
      }
      return List<BibleBook>.unmodifiable(books);
    });
  }

  @override
  Future<List<int>> getChapters({
    required String translationId,
    required String bookId,
  }) {
    final id = _checkedTranslationId(translationId);
    final book = _checkedBookId(bookId);
    return _cached(_chapterLists, '$id:$book', () async {
      final data = await _request(Uri.https(
        _host,
        '/data/${id.toLowerCase()}/$book',
      ));
      final rows = data['chapters'];
      if (rows is! List || rows.isEmpty) throw _invalidResponse();
      final chapters = <int>[];
      for (final row in rows) {
        if (row is! Map<String, dynamic> ||
            row['chapter'] is! int ||
            (row['chapter'] as int) < 1) {
          throw _invalidResponse();
        }
        chapters.add(row['chapter'] as int);
      }
      chapters.sort();
      return List<int>.unmodifiable(chapters);
    });
  }

  @override
  Future<BibleChapter> getChapter({
    required String translationId,
    required String bookId,
    required int chapter,
  }) {
    final id = _checkedTranslationId(translationId);
    final book = _checkedBookId(bookId);
    if (chapter < 1) {
      throw const BibleProviderException(
        BibleFailureKind.invalidReference,
        'Choose a chapter number greater than zero.',
      );
    }
    return _cached(_chapters, '$id:$book:$chapter', () async {
      final data = await _request(Uri.https(
        _host,
        '/data/${id.toLowerCase()}/$book/$chapter',
      ));
      final rows = data['verses'];
      if (rows is! List || rows.isEmpty) throw _invalidResponse();
      final verses = <BibleVerse>[];
      String? bookName;
      for (final row in rows) {
        if (row is! Map<String, dynamic> ||
            row['book_id'] is! String ||
            (row['book_id'] as String).toUpperCase() != book ||
            row['book'] is! String ||
            row['chapter'] != chapter ||
            row['verse'] is! int ||
            (row['verse'] as int) < 1 ||
            row['text'] is! String ||
            (row['text'] as String).trim().isEmpty) {
          throw _invalidResponse();
        }
        bookName ??= row['book'] as String;
        verses.add(BibleVerse(
          number: row['verse'] as int,
          text: row['text'] as String,
        ));
      }
      return BibleChapter(
        bookId: book,
        bookName: bookName!,
        number: chapter,
        translation: _translationFromResponse(data, id),
        verses: List<BibleVerse>.unmodifiable(verses),
        sourceLabel: _source,
      );
    });
  }

  Future<T> _cached<T>(
    Map<String, Future<T>> cache,
    String key,
    Future<T> Function() fetch,
  ) async {
    final existing = cache[key];
    if (existing != null) return existing;
    final pending = fetch();
    cache[key] = pending;
    try {
      return await pending;
    } catch (_) {
      cache.remove(key);
      rethrow;
    }
  }

  Future<Map<String, dynamic>> _request(Uri uri) async {
    late String response;
    try {
      response = await transport.fetchBibleText(uri).timeout(_timeout);
    } on TimeoutException {
      throw const BibleProviderException(
        BibleFailureKind.network,
        'The Bible service timed out. Please try again.',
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

  BibleTranslation _translationFromResponse(
    Map<String, dynamic> data,
    String requestedId,
  ) {
    final nested = data['translation'];
    final metadata = nested is Map<String, dynamic> ? nested : null;
    final returnedId = data['translation_id'] ?? metadata?['identifier'];
    if (returnedId is! String ||
        returnedId.toUpperCase() != requestedId) {
      throw _invalidResponse();
    }
    for (final translation in supportedTranslations) {
      if (translation.id == requestedId) return translation;
    }
    final name = data['translation_name'] ?? metadata?['name'];
    final license = data['translation_note'] ?? metadata?['license'];
    if (name is! String || license is! String) throw _invalidResponse();
    return BibleTranslation(
      id: requestedId,
      name: name,
      licenseLabel: license,
    );
  }

  String _checkedTranslationId(String value) {
    final id = value.trim().toLowerCase();
    if (!_translationIdPattern.hasMatch(id)) {
      throw const BibleProviderException(
        BibleFailureKind.unsupportedTranslation,
        'Choose an available Bible version.',
      );
    }
    final catalog = _translations;
    if (catalog != null &&
        !catalog.any((translation) => translation.id.toLowerCase() == id)) {
      throw const BibleProviderException(
        BibleFailureKind.unsupportedTranslation,
        'This Bible version is no longer available.',
      );
    }
    return id.toUpperCase();
  }

  String _checkedBookId(String value) {
    final id = value.trim().toLowerCase();
    if (!_bookIdPattern.hasMatch(id)) {
      throw const BibleProviderException(
        BibleFailureKind.invalidReference,
        'Choose a valid Bible book.',
      );
    }
    return id.toUpperCase();
  }

  String _normalizeReference(String reference) => reference
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAll(RegExp(r'\s*:\s*'), ':')
      .replaceAll(RegExp(r'\s*-\s*'), '-');

  BibleProviderException _invalidResponse() => const BibleProviderException(
        BibleFailureKind.unknown,
        'The Bible service returned an unexpected response. Please retry.',
      );
}
