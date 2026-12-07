import 'dart:convert';
import 'dart:io';

/// Fetches Bible API text on mobile and desktop platforms.
Future<String> fetchBibleText(Uri uri) async {
  final client = HttpClient();
  try {
    final request = await client.getUrl(uri);
    final response = await request.close();
    if (response.statusCode < 200 || response.statusCode >= 300) {
      await response.drain();
      throw HttpException('Bible API returned ${response.statusCode}', uri: uri);
    }
    return await utf8.decoder.bind(response).join();
  } finally {
    client.close();
  }
}
