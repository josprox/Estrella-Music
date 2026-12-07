/// Cross-platform rules for deciding when a track has actually finished.
///
/// The native player duration is authoritative once it is available. Catalog
/// metadata is only a fallback because it is frequently rounded or stale.
class PlaybackCompletionPolicy {
  const PlaybackCompletionPolicy._();

  static const endTolerance = Duration(milliseconds: 120);

  static Duration? effectiveDuration({
    required Duration? playerDuration,
    required Duration? metadataDuration,
  }) {
    if (_isUsable(playerDuration)) return playerDuration;
    if (_isUsable(metadataDuration)) return metadataDuration;
    return null;
  }

  static bool isAtActualEnd({
    required Duration position,
    required Duration? duration,
  }) {
    if (!_isUsable(duration)) return false;
    return position + endTolerance >= duration!;
  }

  static bool _isUsable(Duration? value) =>
      value != null && value > Duration.zero;
}
