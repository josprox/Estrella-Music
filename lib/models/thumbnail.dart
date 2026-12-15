import 'package:get/get.dart';

class Thumbnail {
  Thumbnail(this._url);
  final String _url;

  static final RegExp _whPattern = RegExp(r'=w\d+-h\d+');
  static final RegExp _sPattern = RegExp(r'=s\d+[^/\s]*');

  /// Selects the highest-resolution thumbnail URL from an API `thumbnails` list.
  static String bestUrl(dynamic thumbnails) {
    if (thumbnails is! List || thumbnails.isEmpty) return '';
    String best = '';
    int bestArea = -1;
    for (final entry in thumbnails) {
      if (entry is! Map) continue;
      final candidate = entry['url']?.toString().trim() ?? '';
      if (candidate.isEmpty) continue;
      final width = (entry['width'] is num)
          ? (entry['width'] as num).toInt()
          : int.tryParse('${entry['width']}') ?? 0;
      final height = (entry['height'] is num)
          ? (entry['height'] as num).toInt()
          : int.tryParse('${entry['height']}') ?? 0;
      final area = width * height;
      if (best.isEmpty || area > bestArea || (area == 0 && bestArea <= 0)) {
        best = candidate;
        if (area > bestArea) bestArea = area;
      }
    }
    return best;
  }

  String sizewith(int size) {
    if (_url.isEmpty) return '';
    if (_url.contains("-rj") && _url.contains("=")) {
      return "${_url.split("=")[0]}=w$size-h$size-l90-rj";
    }
    if (_whPattern.hasMatch(_url)) {
      return _url.replaceFirst(_whPattern, "=w$size-h$size");
    }
    if (_sPattern.hasMatch(_url)) {
      return _url.replaceFirst(_sPattern, "=s$size");
    }
    if (_url.contains("i.yti") && size >= 600) {
      return _url
          .replaceFirst("sddefault", "maxresdefault")
          .replaceFirst("mqdefault", "hqdefault");
    }
    return _url;
  }

  String get url => _url;
  String get high => sizewith(400); //450
  String get medium => sizewith(250); //350
  String get low => sizewith(150);
  String get extraHigh =>
      GetPlatform.isDesktop ? sizewith(1000) : sizewith(600); //150
}
