class ArtistCreditMatcher {
  ArtistCreditMatcher(String name) : _name = _normalize(name);

  final String _name;
  static final _spaces = RegExp(r'\s+');
  static final _separator = RegExp(
    r'\s*[,;&]\s*|\s+(?:y|con|and|x|feat\.?|ft\.?|featuring)\s+',
  );

  static String _normalize(String name) =>
      name.trim().toLowerCase().replaceAll(_spaces, ' ');

  bool matches(Map song) {
    if (_name.isEmpty) return false;
    final extras = song['extras'];
    final credits =
        song['artists'] ?? (extras is Map ? extras['artists'] : null);
    if (credits is List && credits.isNotEmpty) {
      for (final credit in credits) {
        final name = credit is Map ? credit['name'] : credit;
        if (name is String && _matchesName(name, credits.length == 1)) {
          return true;
        }
      }
      return false;
    }
    final artist = song['artist'];
    return artist is String && _matchesName(artist, true);
  }

  bool _matchesName(String name, bool allowCombined) {
    final normalized = _normalize(name);
    return normalized == _name ||
        (allowCombined && normalized.split(_separator).contains(_name));
  }
}
