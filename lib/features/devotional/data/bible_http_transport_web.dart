import 'dart:html' as html;

/// Fetches Bible API text with the browser's CORS-aware HTTP transport.
Future<String> fetchBibleText(Uri uri) async {
  final response = await html.HttpRequest.request(uri.toString(), method: 'GET');
  final status = response.status;
  if (status == null || status < 200 || status >= 300) {
    throw StateError('Bible API returned ${status ?? 'no status'}');
  }
  return response.responseText ?? '';
}
