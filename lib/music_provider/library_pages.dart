import 'package:dio/dio.dart';

/// A throttled page is safe to repeat. Keep the cursor and already received
/// pages in memory, and never retry writes or advance on an incomplete page.
Future<Response<dynamic>> requestLibraryPage(
  Future<Response<dynamic>> Function() request, {
  Future<void> Function(Duration) wait = Future<void>.delayed,
}) async {
  for (var attempt = 0;; attempt++) {
    try {
      final response = await request();
      if (!const {429, 502, 503, 504}.contains(response.statusCode)) {
        return response;
      }
      throw DioException.badResponse(
        statusCode: response.statusCode!,
        requestOptions: response.requestOptions,
        response: response,
      );
    } on DioException catch (error) {
      final status = error.response?.statusCode;
      final transient = const {429, 502, 503, 504}.contains(status) ||
          error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.connectionError;
      if (!transient || attempt >= 2) rethrow;
      final retryAfter =
          int.tryParse(error.response?.headers.value('retry-after') ?? '');
      if (retryAfter != null && retryAfter > 120) rethrow;
      final seconds = retryAfter ?? (status == 429 ? 60 : 1 << attempt);
      await wait(Duration(seconds: seconds < 1 ? 1 : seconds));
    }
  }
}

/// Assemble a consistent snapshot before handing anything to local storage.
Future<Map<String, dynamic>> readLibraryPages(
  Future<Map<String, dynamic>> Function(Map<String, dynamic>) fetch, {
  List<String> collections = const [
    'favorites',
    'recent_plays',
    'albums',
    'artists',
    'playlists',
  ],
  bool allowLegacy = false,
}) async {
  final result = <String, dynamic>{'status': 'success', 'downloads': []};
  int? version;
  for (final kind in collections) {
    final rows = <dynamic>[];
    var offset = 0;
    while (true) {
      final response = await fetch({
        'collection': kind,
        'limit': kind == 'playlists' ? 3 : 200,
        'offset': offset,
        if (version != null) 'version': version,
      });
      final data = response['data'] ?? response;
      if (allowLegacy &&
          version == null &&
          response['status'] == 'success' &&
          response['favorites'] is List &&
          response['playlists'] is List &&
          response['server_version'] != null) {
        return response;
      }
      if (data is! Map ||
          data['version'] is! int ||
          data['hasMore'] is! bool ||
          data[kind] is! List) {
        throw const FormatException('Invalid library page');
      }
      version ??= data['version'] as int;
      if (version != data['version']) {
        throw StateError('Library changed during pagination');
      }
      if (kind == 'favorites' && offset == 0) {
        result['settings'] = data['settings'];
        result['visitor_id'] = data['visitor_id'];
      }
      final page = data[kind] as List;
      rows.addAll(page);
      if (data['hasMore'] == false) break;
      if (page.isEmpty || data['nextOffset'] != rows.length) {
        throw const FormatException('Invalid library cursor');
      }
      offset = rows.length;
    }
    result[kind] = rows;
  }
  result['server_version'] = version;
  return result;
}
