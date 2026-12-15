import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:estrella_music/services/stats/wrapped_stats_service.dart';
import 'package:estrella_music/ui/player/player_controller.dart';

/// Dynamic editorial color palette extracted from the user's #1 song artwork.
class WrappedTheme {
  const WrappedTheme({
    required this.bgTop,
    required this.bgBottom,
    required this.altTop,
    required this.altBottom,
    required this.cardDark,
    required this.accentPrimary,
    required this.accentSecondary,
    required this.cream,
    required this.ink,
  });

  final Color bgTop;
  final Color bgBottom;
  final Color altTop;
  final Color altBottom;
  final Color cardDark;
  final Color accentPrimary;
  final Color accentSecondary;
  final Color cream;
  final Color ink;

  static const fallback = WrappedTheme(
    bgTop: Color(0xFF4F3724),
    bgBottom: Color(0xFF281B11),
    altTop: Color(0xFF47441F),
    altBottom: Color(0xFF25240F),
    cardDark: Color(0xFF3A281A),
    accentPrimary: Color(0xFFF6B28B),
    accentSecondary: Color(0xFFC9CD8D),
    cream: Color(0xFFF5DDD0),
    ink: Color(0xFF1E120A),
  );

  static WrappedTheme fromSeedColor(Color seed) {
    final hsl = HSLColor.fromColor(seed);
    final hue = hsl.hue;
    final sat = hsl.saturation.clamp(0.32, 0.78);
    final altHue = (hue + 42) % 360;
    final compHue = (hue + 145) % 360;

    return WrappedTheme(
      bgTop: HSLColor.fromAHSL(1, hue, (sat * 0.78).clamp(0.25, 0.62), 0.21)
          .toColor(),
      bgBottom: HSLColor.fromAHSL(1, hue, (sat * 0.85).clamp(0.28, 0.68), 0.10)
          .toColor(),
      altTop: HSLColor.fromAHSL(1, altHue, (sat * 0.7).clamp(0.22, 0.56), 0.20)
          .toColor(),
      altBottom:
          HSLColor.fromAHSL(1, altHue, (sat * 0.75).clamp(0.25, 0.60), 0.10)
              .toColor(),
      cardDark: HSLColor.fromAHSL(1, hue, (sat * 0.72).clamp(0.22, 0.58), 0.15)
          .toColor(),
      accentPrimary:
          HSLColor.fromAHSL(1, hue, sat.clamp(0.55, 0.88), 0.76).toColor(),
      accentSecondary:
          HSLColor.fromAHSL(1, altHue, (sat * 0.8).clamp(0.45, 0.75), 0.78)
              .toColor(),
      cream: HSLColor.fromAHSL(1, compHue, 0.32, 0.91).toColor(),
      ink: HSLColor.fromAHSL(1, hue, 0.48, 0.08).toColor(),
    );
  }

  static Future<WrappedTheme> extractFromArt(Uri? artUri) async {
    final url = artUri?.toString() ?? '';
    if (url.isEmpty || !url.startsWith('http')) return fallback;
    try {
      final palette = await PaletteGenerator.fromImageProvider(
        CachedNetworkImageProvider(url),
        size: const Size(120, 120),
        maximumColorCount: 16,
      );
      final seed = palette.vibrantColor?.color ??
          palette.lightVibrantColor?.color ??
          palette.dominantColor?.color ??
          palette.mutedColor?.color;
      if (seed == null) return fallback;
      return fromSeedColor(seed);
    } catch (_) {
      return fallback;
    }
  }
}

class WrappedScreen extends StatefulWidget {
  const WrappedScreen({super.key, this.initialSummary});

  final WrappedSummary? initialSummary;

  @override
  State<WrappedScreen> createState() => _WrappedScreenState();
}

class _WrappedScreenState extends State<WrappedScreen>
    with TickerProviderStateMixin {
  static const int _totalSlides = 12;
  int _currentSlide = 0;
  bool _isLoading = true;
  bool _isMuted = false;
  int _previousVolume = 100;
  WrappedSummary? _summary;
  WrappedTheme _theme = WrappedTheme.fallback;
  final FocusNode _focusNode = FocusNode();
  late final AnimationController _ambientController;
  late final AnimationController _spinController;

  @override
  void initState() {
    super.initState();
    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat();

    if (widget.initialSummary != null) {
      _summary = widget.initialSummary;
      _isLoading = false;
      _initThemeAndAudio(widget.initialSummary!);
    } else {
      _loadStats();
    }
  }

  @override
  void dispose() {
    if (_isMuted && Get.isRegistered<PlayerController>()) {
      Get.find<PlayerController>().setVolume(_previousVolume);
    }
    _ambientController.dispose();
    _spinController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadStats() async {
    final summary = await WrappedStatsService.loadCurrentYearSummary();
    if (!mounted) return;
    setState(() {
      _summary = summary;
      _isLoading = false;
    });
    _initThemeAndAudio(summary);
  }

  Future<void> _initThemeAndAudio(WrappedSummary summary) async {
    _startTopSongPlayback(summary);
    final extracted =
        await WrappedTheme.extractFromArt(summary.topSong?.artUri);
    if (!mounted) return;
    setState(() => _theme = extracted);
  }

  void _startTopSongPlayback(WrappedSummary summary) {
    final topItem = summary.topSong?.mediaItem;
    if (topItem == null || !Get.isRegistered<PlayerController>()) return;
    final player = Get.find<PlayerController>();
    _previousVolume = player.volume.value;
    if (player.currentSong.value?.id != topItem.id) {
      player.pushSongToQueue(topItem);
    }
  }

  void _toggleMute() {
    if (!Get.isRegistered<PlayerController>()) return;
    final player = Get.find<PlayerController>();
    setState(() {
      _isMuted = !_isMuted;
      if (_isMuted) {
        _previousVolume = player.volume.value;
        player.setVolume(0);
      } else {
        player.setVolume(_previousVolume > 0 ? _previousVolume : 100);
      }
    });
  }

  void _nextSlide() {
    if (_currentSlide < _totalSlides - 1) {
      setState(() => _currentSlide++);
    }
  }

  void _prevSlide() {
    if (_currentSlide > 0) {
      setState(() => _currentSlide--);
    }
  }

  void _openShareModal() {
    final summary = _summary;
    if (summary == null) return;
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.78),
      builder: (_) => _WrappedShareDialog(summary: summary, theme: _theme),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isDesktopOrTablet = size.width >= 600;

    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: (event) {
        if (event is! KeyDownEvent) return;
        if (event.logicalKey == LogicalKeyboardKey.arrowRight ||
            event.logicalKey == LogicalKeyboardKey.space) {
          _nextSlide();
        } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
          _prevSlide();
        } else if (event.logicalKey == LogicalKeyboardKey.escape) {
          Navigator.of(context).maybePop();
        }
      },
      child: Scaffold(
        backgroundColor:
            isDesktopOrTablet ? _theme.ink : _theme.bgBottom,
        body: SafeArea(
          child: Center(
            child: _isLoading
                ? CircularProgressIndicator(color: _theme.accentPrimary)
                : _buildResponsiveFrame(isDesktopOrTablet),
          ),
        ),
      ),
    );
  }

  Widget _buildResponsiveFrame(bool isDesktopOrTablet) {
    final summary = _summary!;
    final storyCard = _buildStoryCard(summary, isDesktopOrTablet);

    if (!isDesktopOrTablet) {
      return storyCard;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _DesktopNavCircleButton(
            icon: Icons.chevron_left_rounded,
            enabled: _currentSlide > 0,
            theme: _theme,
            onTap: _prevSlide,
          ),
          const SizedBox(width: 22),
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420, maxHeight: 750),
              child: AspectRatio(
                aspectRatio: 9 / 16,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: _theme.accentPrimary.withValues(alpha: 0.16),
                        blurRadius: 42,
                        spreadRadius: 2,
                      ),
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.55),
                        blurRadius: 36,
                        offset: const Offset(0, 14),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: storyCard,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 22),
          _DesktopNavCircleButton(
            icon: Icons.chevron_right_rounded,
            enabled: _currentSlide < _totalSlides - 1,
            theme: _theme,
            onTap: _nextSlide,
          ),
        ],
      ),
    );
  }

  Widget _buildStoryCard(WrappedSummary summary, bool isDesktopOrTablet) {
    final useAlt = _currentSlide == 3 || _currentSlide == 9 || _currentSlide == 10;
    return GestureDetector(
      onHorizontalDragEnd: (details) {
        final v = details.primaryVelocity ?? 0;
        if (v < -250) _nextSlide();
        if (v > 250) _prevSlide();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: useAlt
                ? [_theme.altTop, _theme.altBottom]
                : [_theme.bgTop, _theme.bgBottom],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeOutCubic,
                child: KeyedSubtree(
                  key: ValueKey(_currentSlide),
                  child: _buildSlide(_currentSlide, summary),
                ),
              ),
            ),

            // Left / Right tap zones on mobile
            if (!isDesktopOrTablet) ...[
              Positioned(
                left: 0,
                top: 70,
                bottom: 96,
                width: 82,
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: _prevSlide,
                ),
              ),
              Positioned(
                right: 0,
                top: 70,
                bottom: 96,
                width: 82,
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: _nextSlide,
                ),
              ),
            ],

            // Top progress bars + Controls
            Positioned(
              top: 14,
              left: 16,
              right: 16,
              child: Column(
                children: [
                  Row(
                    children: List.generate(_totalSlides, (index) {
                      final active = index <= _currentSlide;
                      return Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          height: 3.5,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                            color: active
                                ? _theme.cream
                                : Colors.white.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: _theme.ink.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.auto_awesome_rounded,
                                size: 13, color: _theme.accentPrimary),
                            const SizedBox(width: 5),
                            Text(
                              'WRAPPED ${summary.year}',
                              style: TextStyle(
                                color: _theme.cream,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Material(
                        color: _theme.cream,
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: _toggleMute,
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Icon(
                              _isMuted
                                  ? Icons.volume_off_rounded
                                  : Icons.volume_up_rounded,
                              size: 19,
                              color: _theme.ink,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Material(
                        color: _theme.cream,
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => Navigator.of(context).maybePop(),
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Icon(
                              Icons.close_rounded,
                              size: 19,
                              color: _theme.ink,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlide(int index, WrappedSummary s) {
    switch (index) {
      case 0:
        return _IntroSlide(
          summary: s,
          theme: _theme,
          ambient: _ambientController,
          spin: _spinController,
        );
      case 1:
        return _MinutesSlide(summary: s, theme: _theme);
      case 2:
        return _PeakHourSlide(
            summary: s, theme: _theme, ambient: _ambientController);
      case 3:
        return _MonthlyTrendSlide(summary: s, theme: _theme);
      case 4:
        return _TopSongSlide(
            summary: s, theme: _theme, spin: _spinController);
      case 5:
        return _TopSongsListSlide(summary: s, theme: _theme);
      case 6:
        return _TopArtistSlide(
            summary: s, theme: _theme, spin: _spinController);
      case 7:
        return _TopArtistsListSlide(summary: s, theme: _theme);
      case 8:
        return _TopAlbumSlide(
            summary: s, theme: _theme, spin: _spinController);
      case 9:
        return _StreakAndDaySlide(
            summary: s, theme: _theme, ambient: _ambientController);
      case 10:
        return _PersonalitySlide(
            summary: s, theme: _theme, ambient: _ambientController);
      case 11:
      default:
        return _FinalSummarySlide(
          summary: s,
          theme: _theme,
          ambient: _ambientController,
          onShare: _openShareModal,
        );
    }
  }
}

// ─── Slide 1: Intro ──────────────────────────────────────────────────────────
class _IntroSlide extends StatelessWidget {
  const _IntroSlide({
    required this.summary,
    required this.theme,
    required this.ambient,
    required this.spin,
  });
  final WrappedSummary summary;
  final WrappedTheme theme;
  final Animation<double> ambient;
  final Animation<double> spin;

  @override
  Widget build(BuildContext context) {
    final art = summary.topSong?.artUri ?? summary.topArtist?.artUri;
    return Stack(
      children: [
        Positioned.fill(
          top: 56,
          bottom: 220,
          child: AnimatedBuilder(
            animation: spin,
            builder: (_, __) => CustomPaint(
              painter: _SunburstPainter(
                color: theme.cream.withValues(alpha: 0.2),
                rays: 12,
                rotation: spin.value * 2 * math.pi,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(26, 76, 26, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Center(
                child: AnimatedBuilder(
                  animation: ambient,
                  builder: (_, child) => Transform.translate(
                    offset:
                        Offset(0, 6 * math.sin(ambient.value * 2 * math.pi)),
                    child: child,
                  ),
                  child: _ScallopedArt(artUri: art, size: 176, theme: theme),
                ),
              ).animate().scale(
                    begin: const Offset(0.7, 0.7),
                    duration: 500.ms,
                    curve: Curves.easeOutBack,
                  ),
              const Spacer(),
              _TagPill(
                text: 'Le diste play.',
                backgroundColor: theme.accentSecondary,
                inkColor: theme.ink,
              ).animate().fadeIn(duration: 320.ms).slideX(begin: -0.15),
              const SizedBox(height: 10),
              Text(
                '${summary.year}',
                style: TextStyle(
                  color: theme.accentPrimary,
                  fontSize: 78,
                  fontWeight: FontWeight.w900,
                  height: 0.94,
                  letterSpacing: -2,
                ),
              ).animate().fadeIn(delay: 120.ms).slideY(begin: 0.18),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _StatPill(
                    '${summary.totalPlays} ${summary.totalPlays == 1 ? 'reproducción' : 'reproducciones'}',
                    theme: theme,
                  ),
                  _StatPill(
                    '${summary.uniqueArtists} ${summary.uniqueArtists == 1 ? 'artista' : 'artistas'}',
                    theme: theme,
                  ),
                  _StatPill(
                    '${summary.uniqueAlbums} ${summary.uniqueAlbums == 1 ? 'álbum' : 'álbumes'}',
                    theme: theme,
                  ),
                ],
              ).animate().fadeIn(delay: 240.ms).slideY(begin: 0.18),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Slide 2: Minutes & Hours ────────────────────────────────────────────────
class _MinutesSlide extends StatelessWidget {
  const _MinutesSlide({required this.summary, required this.theme});
  final WrappedSummary summary;
  final WrappedTheme theme;

  @override
  Widget build(BuildContext context) {
    final hours = summary.totalHours;
    final movies = (summary.totalMinutes / 110).floor();
    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 78, 26, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          Center(
            child: SizedBox(
              width: 236,
              height: 236,
              child: CustomPaint(
                painter: _ClockDialPainter(color: theme.accentSecondary),
                child: Center(
                  child: TweenAnimationBuilder<int>(
                    tween: IntTween(begin: 0, end: summary.totalMinutes),
                    duration: const Duration(milliseconds: 950),
                    curve: Curves.easeOutCubic,
                    builder: (_, val, __) => Text(
                      '$val',
                      style: TextStyle(
                        color: theme.accentPrimary,
                        fontSize: 60,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -2,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              'minutos escuchados',
              style: TextStyle(
                color: theme.cream,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const Spacer(),
          _TagPill(
            text: 'Tiempo bien invertido',
            backgroundColor: theme.accentPrimary,
            inkColor: theme.ink,
          ).animate().fadeIn().slideX(begin: -0.15),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _StatPill('${hours.toStringAsFixed(1)} horas',
                  theme: theme, color: theme.accentSecondary),
              if (movies >= 1)
                _StatPill('≈ $movies ${movies == 1 ? 'película' : 'películas'}',
                    theme: theme),
              _StatPill('${summary.uniqueSongs} canciones', theme: theme),
            ],
          ).animate().fadeIn(delay: 180.ms),
          const SizedBox(height: 14),
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: theme.accentSecondary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Cada minuto contó en tu banda sonora de ${summary.year}.',
            style: TextStyle(
              color: theme.cream.withValues(alpha: 0.8),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Slide 3: Day Rhythm & Peak Hour ─────────────────────────────────────────
class _PeakHourSlide extends StatelessWidget {
  const _PeakHourSlide({
    required this.summary,
    required this.theme,
    required this.ambient,
  });
  final WrappedSummary summary;
  final WrappedTheme theme;
  final Animation<double> ambient;

  String _formatHour(int hour) {
    final h12 = hour % 12 == 0 ? 12 : hour % 12;
    final period = hour >= 12 ? 'p.m.' : 'a.m.';
    return '$h12:00 $period';
  }

  @override
  Widget build(BuildContext context) {
    final startHour = (summary.peakHour - 4).clamp(0, 17);
    final windowHours = List.generate(7, (i) => startHour + i);
    final maxVal = math.max(
      1,
      windowHours.map((h) => summary.hourlyPlays[h]).fold(0, math.max),
    );

    final periods = [
      ('Mañana', summary.dayPeriodPlays['morning'] ?? 0),
      ('Tarde', summary.dayPeriodPlays['afternoon'] ?? 0),
      ('Noche', summary.dayPeriodPlays['evening'] ?? 0),
      ('Madrugada', summary.dayPeriodPlays['night'] ?? 0),
    ];
    final totalPeriod = math.max(
      1,
      periods.fold<int>(0, (sum, e) => sum + e.$2),
    );

    return Stack(
      children: [
        Positioned(
          top: 86,
          left: 0,
          right: 0,
          height: 240,
          child: AnimatedBuilder(
            animation: ambient,
            builder: (_, __) => CustomPaint(
              painter: _WavyLinesPainter(
                color: theme.cream.withValues(alpha: 0.25),
                phase: ambient.value * 2 * math.pi,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(26, 98, 26, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 180,
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
                decoration: BoxDecoration(
                  color: theme.cardDark.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: theme.cream.withValues(alpha: 0.65),
                    width: 2,
                  ),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: windowHours.map((h) {
                          final val = summary.hourlyPlays[h];
                          final factor = val == 0 ? 0.06 : (val / maxVal);
                          final isPeak = h == summary.peakHour;
                          return Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 5),
                              child: FractionallySizedBox(
                                heightFactor: factor.clamp(0.06, 1.0),
                                alignment: Alignment.bottomCenter,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: isPeak
                                        ? theme.accentPrimary
                                        : theme.cream.withValues(alpha: 0.26),
                                    borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(6)),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    Divider(color: theme.cream.withValues(alpha: 0.5), height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(_formatHour(windowHours.first),
                            style: TextStyle(color: theme.cream, fontSize: 10.5)),
                        Text(_formatHour(windowHours[3]),
                            style: TextStyle(color: theme.cream, fontSize: 10.5)),
                        Text(_formatHour(windowHours.last),
                            style: TextStyle(color: theme.cream, fontSize: 10.5)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: periods.map((p) {
                  final pct = ((p.$2 / totalPeriod) * 100).round();
                  return _StatPill('${p.$1} $pct%',
                      theme: theme, color: theme.cream.withValues(alpha: 0.88));
                }).toList(),
              ),
              const Spacer(),
              _TagPill(
                text: 'Tu hora pico',
                backgroundColor: theme.accentPrimary,
                inkColor: theme.ink,
              ).animate().fadeIn().slideX(begin: -0.15),
              const SizedBox(height: 8),
              Text(
                _formatHour(summary.peakHour),
                style: TextStyle(
                  color: theme.accentPrimary,
                  fontSize: 46,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.5,
                ),
              ).animate().fadeIn(delay: 120.ms),
              const SizedBox(height: 8),
              _StatPill(
                '${summary.peakHourPlays} ${summary.peakHourPlays == 1 ? 'reproducción' : 'reproducciones'}',
                theme: theme,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Slide 4: Monthly Trend ──────────────────────────────────────────────────
class _MonthlyTrendSlide extends StatelessWidget {
  const _MonthlyTrendSlide({required this.summary, required this.theme});
  final WrappedSummary summary;
  final WrappedTheme theme;

  static const _months = [
    'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
    'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'
  ];
  static const _fullMonths = [
    'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
  ];
  static const _weekdays = [
    'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo'
  ];

  @override
  Widget build(BuildContext context) {
    final maxMonth = math.max(1, summary.monthlyPlays.fold(0, math.max));
    final peakMonthName = _fullMonths[(summary.peakMonth - 1).clamp(0, 11)];
    final favDayName = _weekdays[(summary.favoriteWeekday - 1).clamp(0, 6)];

    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 98, 26, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 205,
            padding: const EdgeInsets.fromLTRB(12, 18, 12, 12),
            decoration: BoxDecoration(
              color: theme.cardDark.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                  color: theme.accentSecondary.withValues(alpha: 0.6), width: 2),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(12, (m) {
                final val = summary.monthlyPlays[m];
                final isPeak = (m + 1) == summary.peakMonth;
                final frac = val == 0 ? 0.08 : (val / maxMonth).clamp(0.12, 1.0);
                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: FractionallySizedBox(
                            heightFactor: frac,
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 2.5),
                              decoration: BoxDecoration(
                                color: isPeak
                                    ? theme.accentPrimary
                                    : theme.accentSecondary
                                        .withValues(alpha: 0.35),
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _months[m][0],
                        style: TextStyle(
                          color: isPeak
                              ? theme.accentPrimary
                              : theme.cream.withValues(alpha: 0.7),
                          fontSize: 10,
                          fontWeight:
                              isPeak ? FontWeight.w900 : FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ).animate().fadeIn().slideY(begin: 0.1),
          const Spacer(),
          _TagPill(
            text: 'Tu mes más musical',
            backgroundColor: theme.accentSecondary,
            inkColor: theme.ink,
          ).animate().fadeIn(delay: 120.ms),
          const SizedBox(height: 10),
          Text(
            peakMonthName,
            style: TextStyle(
              color: theme.accentPrimary,
              fontSize: 44,
              fontWeight: FontWeight.w900,
              letterSpacing: -1.2,
            ),
          ).animate().fadeIn(delay: 200.ms),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _StatPill('Día favorito: $favDayName',
                  theme: theme, color: theme.accentSecondary),
              _StatPill('${summary.activeDays.length} días activos',
                  theme: theme),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Slide 5: Top Song #1 ────────────────────────────────────────────────────
class _TopSongSlide extends StatelessWidget {
  const _TopSongSlide({
    required this.summary,
    required this.theme,
    required this.spin,
  });
  final WrappedSummary summary;
  final WrappedTheme theme;
  final Animation<double> spin;

  @override
  Widget build(BuildContext context) {
    final top = summary.topSong;
    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 86, 26, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          Center(
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                RotationTransition(
                  turns: spin,
                  child: Container(
                    width: 245,
                    height: 245,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: theme.cream.withValues(alpha: 0.92),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 22,
                        ),
                      ],
                    ),
                    child: CustomPaint(
                      painter: _VinylGroovesPainter(
                        color: theme.ink.withValues(alpha: 0.14),
                      ),
                      child: Center(
                        child: _ScallopedArt(
                            artUri: top?.artUri, size: 122, theme: theme),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 2,
                  right: 2,
                  child: _StarburstBadge(
                    label: '1',
                    color: theme.accentSecondary,
                    inkColor: theme.ink,
                  ),
                ),
              ],
            ),
          ).animate().scale(
                begin: const Offset(0.75, 0.75),
                duration: 480.ms,
                curve: Curves.easeOutBack,
              ),
          const Spacer(),
          _TagPill(
            text: 'Tu canción #1',
            backgroundColor: theme.accentSecondary,
            inkColor: theme.ink,
          ),
          const SizedBox(height: 10),
          Text(
            top?.title ?? 'Sin datos aún',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: theme.accentPrimary,
              fontSize: 30,
              fontWeight: FontWeight.w900,
              height: 1.06,
              letterSpacing: -0.7,
            ),
          ),
          const SizedBox(height: 12),
          if (top != null)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _StatPill(top.subtitle, theme: theme),
                _StatPill('${top.plays} ${top.plays == 1 ? 'vez' : 'veces'}',
                    theme: theme),
                _StatPill('${top.minutes}m', theme: theme),
              ],
            ),
        ],
      ),
    );
  }
}

// ─── Slide 6: Top 5 Songs (Interactive Preview) ──────────────────────────────
class _TopSongsListSlide extends StatelessWidget {
  const _TopSongsListSlide({required this.summary, required this.theme});
  final WrappedSummary summary;
  final WrappedTheme theme;

  @override
  Widget build(BuildContext context) {
    final songs = summary.topSongs;
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 92, 22, 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _TagPill(
            text: 'Tu Top 5 de Canciones',
            backgroundColor: theme.accentPrimary,
            inkColor: theme.ink,
          ),
          const SizedBox(height: 6),
          Text(
            'Toca cualquiera para escucharla',
            style: TextStyle(
              color: theme.cream.withValues(alpha: 0.72),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              itemCount: songs.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final item = songs[i];
                return Material(
                  color: theme.cardDark.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      if (item.mediaItem != null &&
                          Get.isRegistered<PlayerController>()) {
                        Get.find<PlayerController>()
                            .pushSongToQueue(item.mediaItem!);
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 24,
                            child: Text(
                              '${i + 1}',
                              style: TextStyle(
                                color: i == 0
                                    ? theme.accentPrimary
                                    : theme.accentSecondary,
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: SizedBox(
                              width: 44,
                              height: 44,
                              child: _NetArt(artUri: item.artUri, theme: theme),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: theme.cream,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  '${item.subtitle} • ${item.plays}x',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: theme.cream.withValues(alpha: 0.7),
                                    fontSize: 11.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.play_circle_fill_rounded,
                            color: theme.accentPrimary,
                            size: 26,
                          ),
                        ],
                      ),
                    ),
                  ),
                ).animate().fadeIn(delay: (i * 80).ms).slideX(begin: 0.08);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Slide 7: Top Artist #1 ──────────────────────────────────────────────────
class _TopArtistSlide extends StatelessWidget {
  const _TopArtistSlide({
    required this.summary,
    required this.theme,
    required this.spin,
  });
  final WrappedSummary summary;
  final WrappedTheme theme;
  final Animation<double> spin;

  @override
  Widget build(BuildContext context) {
    final top = summary.topArtist;
    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 92, 26, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _TagPill(
            text: 'Tu artista #1',
            backgroundColor: theme.accentSecondary,
            inkColor: theme.ink,
          ),
          const SizedBox(height: 10),
          Text(
            top?.title ?? 'Sin datos aún',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: theme.accentPrimary,
              fontSize: 36,
              fontWeight: FontWeight.w900,
              letterSpacing: -1,
            ),
          ),
          const Spacer(),
          Center(
            child: SizedBox(
              width: 260,
              height: 260,
              child: CustomPaint(
                painter: _ConcentricRingsPainter(
                    color: theme.cream.withValues(alpha: 0.78)),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: spin,
                      builder: (_, child) => Transform.scale(
                        scale: 1.0 + 0.04 * math.sin(spin.value * 2 * math.pi),
                        child: child,
                      ),
                      child: _ScallopedArt(
                          artUri: top?.artUri, size: 146, theme: theme),
                    ),
                    Positioned(
                      top: 6,
                      right: 10,
                      child: _StarburstBadge(
                        label: '1',
                        color: theme.accentSecondary,
                        inkColor: theme.ink,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ).animate().scale(
                begin: const Offset(0.8, 0.8),
                duration: 450.ms,
                curve: Curves.easeOutBack,
              ),
          const Spacer(),
          if (top != null)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _StatPill('${top.plays} ${top.plays == 1 ? 'vez' : 'veces'}',
                    theme: theme),
                _StatPill('${top.minutes}m', theme: theme),
                _StatPill('${summary.topArtistSharePercent}% de tu año',
                    theme: theme, color: theme.accentSecondary),
              ],
            ),
        ],
      ),
    );
  }
}

// ─── Slide 8: Top 5 Artists ──────────────────────────────────────────────────
class _TopArtistsListSlide extends StatelessWidget {
  const _TopArtistsListSlide({required this.summary, required this.theme});
  final WrappedSummary summary;
  final WrappedTheme theme;

  @override
  Widget build(BuildContext context) {
    final artists = summary.topArtists;
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 92, 22, 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _TagPill(
            text: 'Tu Top 5 de Artistas',
            backgroundColor: theme.accentSecondary,
            inkColor: theme.ink,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              itemCount: artists.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final item = artists[i];
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: theme.cardDark.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(16),
                    border: i == 0
                        ? Border.all(
                            color: theme.accentPrimary.withValues(alpha: 0.6))
                        : null,
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 24,
                        child: Text(
                          '${i + 1}',
                          style: TextStyle(
                            color: i == 0
                                ? theme.accentPrimary
                                : theme.accentSecondary,
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      ClipOval(
                        child: SizedBox(
                          width: 46,
                          height: 46,
                          child: _NetArt(artUri: item.artUri, theme: theme),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: theme.cream,
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              '${item.plays} ${item.plays == 1 ? 'reproducción' : 'reproducciones'} • ${item.minutes}m',
                              style: TextStyle(
                                color: theme.cream.withValues(alpha: 0.7),
                                fontSize: 11.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: (i * 80).ms).slideX(begin: -0.08);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Slide 9: Top Album #1 ───────────────────────────────────────────────────
class _TopAlbumSlide extends StatelessWidget {
  const _TopAlbumSlide({
    required this.summary,
    required this.theme,
    required this.spin,
  });
  final WrappedSummary summary;
  final WrappedTheme theme;
  final Animation<double> spin;

  @override
  Widget build(BuildContext context) {
    final top = summary.topAlbum;
    return Stack(
      children: [
        Positioned(
          top: 86,
          left: 0,
          right: 0,
          height: 290,
          child: CustomPaint(
            painter: _DiagonalStripesPainter(
              color: theme.cream.withValues(alpha: 0.25),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(26, 108, 26, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Center(
                child: SizedBox(
                  width: 245,
                  height: 205,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.centerLeft,
                    children: [
                      Positioned(
                        right: 8,
                        child: RotationTransition(
                          turns: spin,
                          child: Container(
                            width: 155,
                            height: 155,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: theme.ink,
                            ),
                            child: Center(
                              child: Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: theme.accentPrimary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Transform.rotate(
                        angle: -0.05,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: SizedBox(
                            width: 170,
                            height: 170,
                            child: _NetArt(artUri: top?.artUri, theme: theme),
                          ),
                        ),
                      ),
                      Positioned(
                        top: -12,
                        right: 4,
                        child: _StarburstBadge(
                          label: '1',
                          color: theme.accentPrimary,
                          inkColor: theme.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().scale(
                    begin: const Offset(0.8, 0.8),
                    duration: 450.ms,
                    curve: Curves.easeOutBack,
                  ),
              const Spacer(),
              _TagPill(
                text: 'Tu álbum #1',
                backgroundColor: theme.accentPrimary,
                inkColor: theme.ink,
              ),
              const SizedBox(height: 10),
              Text(
                top?.title ?? 'Sin datos aún',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: theme.accentPrimary,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  height: 1.06,
                ),
              ),
              const SizedBox(height: 12),
              if (top != null)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _StatPill(top.subtitle, theme: theme),
                    _StatPill(
                        '${top.plays} ${top.plays == 1 ? 'vez' : 'veces'}',
                        theme: theme),
                    _StatPill('${top.minutes}m', theme: theme),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Slide 10: Longest Streak & Biggest Day ──────────────────────────────────
class _StreakAndDaySlide extends StatelessWidget {
  const _StreakAndDaySlide({
    required this.summary,
    required this.theme,
    required this.ambient,
  });
  final WrappedSummary summary;
  final WrappedTheme theme;
  final Animation<double> ambient;

  @override
  Widget build(BuildContext context) {
    final day = summary.biggestDay;
    final dayLabel = day != null
        ? DateFormat("EEEE, d 'de' MMMM", 'es').format(day)
        : 'Sin fecha registrada';

    return Stack(
      children: [
        Positioned(
          top: 74,
          left: 0,
          right: 0,
          height: 290,
          child: CustomPaint(
            painter: _ZigZagPainter(
              color: theme.accentSecondary.withValues(alpha: 0.35),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(26, 94, 26, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: theme.cardDark.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: theme.accentSecondary, width: 2),
                ),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 12,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.5,
                  ),
                  itemBuilder: (_, monthIdx) {
                    final month = monthIdx + 1;
                    final daysInMonth =
                        DateUtils.getDaysInMonth(summary.year, month);
                    return Wrap(
                      spacing: 3,
                      runSpacing: 3,
                      children: List.generate(daysInMonth, (d) {
                        final date = DateTime(summary.year, month, d + 1);
                        final active = summary.activeDays.contains(date);
                        return Container(
                          width: 5.5,
                          height: 5.5,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: active
                                ? theme.accentPrimary
                                : theme.cream.withValues(alpha: 0.2),
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),
              const Spacer(),
              _TagPill(
                text: 'Tu racha más larga',
                backgroundColor: theme.accentPrimary,
                inkColor: theme.ink,
              ),
              const SizedBox(height: 6),
              Text(
                '${summary.longestStreakDays} ${summary.longestStreakDays == 1 ? 'día' : 'días'}',
                style: TextStyle(
                  color: theme.accentPrimary,
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.5,
                ),
              ),
              const SizedBox(height: 10),
              _TagPill(
                text: 'Tu día más grande',
                backgroundColor: theme.accentSecondary,
                inkColor: theme.ink,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _StatPill(dayLabel, theme: theme),
                  _StatPill('${summary.biggestDayPlays} plays',
                      theme: theme, color: theme.accentSecondary),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Slide 11: Musical Personality ───────────────────────────────────────────
class _PersonalitySlide extends StatelessWidget {
  const _PersonalitySlide({
    required this.summary,
    required this.theme,
    required this.ambient,
  });
  final WrappedSummary summary;
  final WrappedTheme theme;
  final Animation<double> ambient;

  @override
  Widget build(BuildContext context) {
    final p = summary.personality;
    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 94, 26, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          Center(
            child: AnimatedBuilder(
              animation: ambient,
              builder: (_, __) {
                final pulse =
                    1.0 + 0.08 * math.sin(ambient.value * 2 * math.pi);
                return Transform.scale(
                  scale: pulse,
                  child: Container(
                    width: 195,
                    height: 195,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          theme.accentPrimary,
                          theme.accentSecondary.withValues(alpha: 0.65),
                          theme.bgTop.withValues(alpha: 0.0),
                        ],
                        stops: const [0.25, 0.65, 1.0],
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.auto_awesome_rounded,
                        size: 64,
                        color: theme.ink,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const Spacer(),
          _TagPill(
            text: 'Tu personalidad musical',
            backgroundColor: theme.accentSecondary,
            inkColor: theme.ink,
          ),
          const SizedBox(height: 10),
          Text(
            p.title,
            style: TextStyle(
              color: theme.accentPrimary,
              fontSize: 34,
              fontWeight: FontWeight.w900,
              height: 1.06,
              letterSpacing: -0.8,
            ),
          ).animate().fadeIn().slideY(begin: 0.15),
          const SizedBox(height: 10),
          Text(
            p.tagline,
            style: TextStyle(
              color: theme.cream.withValues(alpha: 0.88),
              fontSize: 14,
              height: 1.45,
            ),
          ).animate().fadeIn(delay: 140.ms),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: p.traits
                .map((t) => _StatPill(t, theme: theme, color: theme.cream))
                .toList(),
          ).animate().fadeIn(delay: 240.ms),
        ],
      ),
    );
  }
}

// ─── Slide 12: Final Summary + Share Instagram Stories CTA ─────────────────────
class _FinalSummarySlide extends StatelessWidget {
  const _FinalSummarySlide({
    required this.summary,
    required this.theme,
    required this.ambient,
    required this.onShare,
  });
  final WrappedSummary summary;
  final WrappedTheme theme;
  final Animation<double> ambient;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final covers = [
      summary.topArtist?.artUri,
      summary.topSong?.artUri,
      summary.topAlbum?.artUri,
    ];
    return Stack(
      children: [
        Positioned(
          top: 30,
          left: 0,
          right: 0,
          height: 190,
          child: AnimatedBuilder(
            animation: ambient,
            builder: (_, __) => CustomPaint(
              painter: _WavyLinesPainter(
                color: theme.accentSecondary.withValues(alpha: 0.35),
                phase: ambient.value * 2 * math.pi,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(26, 76, 26, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: covers
                    .map((uri) =>
                        _ScallopedArt(artUri: uri, size: 86, theme: theme))
                    .toList(),
              ),
              const Spacer(),
              _TagPill(
                text: 'Tu año en música',
                backgroundColor: theme.accentPrimary,
                inkColor: theme.ink,
              ),
              const SizedBox(height: 10),
              Text(
                'Tu Wrapped ${summary.year}',
                style: TextStyle(
                  color: theme.accentPrimary,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${summary.totalPlays}',
                style: TextStyle(
                  color: theme.accentPrimary,
                  fontSize: 52,
                  fontWeight: FontWeight.w900,
                  height: 0.95,
                ),
              ),
              Text(
                'Reproducciones • ${summary.totalMinutes} min',
                style: TextStyle(
                  color: theme.cream,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _StatPill(summary.personality.title,
                      theme: theme, color: theme.accentSecondary),
                  if (summary.topArtist != null)
                    _StatPill(summary.topArtist!.title, theme: theme),
                  if (summary.topSong != null)
                    _StatPill(summary.topSong!.title, theme: theme),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: FilledButton.icon(
                  onPressed: onShare,
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.accentPrimary,
                    foregroundColor: theme.ink,
                    shape: const StadiumBorder(),
                  ),
                  icon: const Icon(Icons.share_rounded, size: 20),
                  label: const Text(
                    'Compartir en Stories (9:16)',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Instagram Stories 1080×1920 (9:16) Share Modal ──────────────────────────
class _WrappedShareDialog extends StatefulWidget {
  const _WrappedShareDialog({
    required this.summary,
    required this.theme,
  });

  final WrappedSummary summary;
  final WrappedTheme theme;

  @override
  State<_WrappedShareDialog> createState() => _WrappedShareDialogState();
}

class _WrappedShareDialogState extends State<_WrappedShareDialog> {
  final GlobalKey _cardKey = GlobalKey();
  bool _isExporting = false;

  /// Captures the 360×640 logical story card at pixelRatio 3.0 = exact 1080×1920 px
  /// (official Instagram Stories recommended resolution).
  Future<Uint8List?> _captureInstagramStoryPng() async {
    final boundary =
        _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;
    final pixelRatio = 1080.0 / boundary.size.width;
    final image = await boundary.toImage(pixelRatio: pixelRatio);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData?.buffer.asUint8List();
  }

  Future<void> _shareCard() async {
    if (_isExporting) return;
    setState(() => _isExporting = true);
    try {
      final pngBytes = await _captureInstagramStoryPng();
      if (pngBytes == null) return;
      final tempDir = await getTemporaryDirectory();
      final file = File(
          '${tempDir.path}/estrella_wrapped_${widget.summary.year}_story.png');
      await file.writeAsBytes(pngBytes, flush: true);

      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path, mimeType: 'image/png')],
          text:
              'Mi Estrella Music Wrapped ${widget.summary.year} 🎵✨ (${widget.summary.totalMinutes} min escuchados)',
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo compartir: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  Future<void> _savePng() async {
    if (_isExporting) return;
    setState(() => _isExporting = true);
    try {
      final pngBytes = await _captureInstagramStoryPng();
      if (pngBytes == null) return;
      final savedUri = await FilePicker.saveFile(
        dialogTitle: 'Guardar Story Wrapped ${widget.summary.year} (1080x1920)',
        fileName: 'estrella_wrapped_${widget.summary.year}_1080x1920.png',
        bytes: pngBytes,
      );
      if (savedUri != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Story 1080×1920 guardada correctamente')),
        );
      }
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.theme;
    final maxH = MediaQuery.sizeOf(context).height * 0.66;

    return Dialog(
      backgroundColor: t.cardDark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Instagram Stories (1080×1920)',
                          style: TextStyle(
                            color: t.cream,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'Formato vertical 9:16 listo para compartir',
                          style: TextStyle(
                            color: t.cream.withValues(alpha: 0.7),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.close_rounded, color: t.cream),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Exact 360×640 logical card inside FittedBox -> exports 1080×1920 PNG
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: maxH),
                child: AspectRatio(
                  aspectRatio: 9 / 16,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: FittedBox(
                      fit: BoxFit.contain,
                      child: RepaintBoundary(
                        key: _cardKey,
                        child: SizedBox(
                          width: 360,
                          height: 640,
                          child: _InstagramStoryCard(
                            summary: widget.summary,
                            theme: t,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),
              Row(
                children: [
                  if (GetPlatform.isDesktop)
                    TextButton.icon(
                      onPressed: _isExporting ? null : _savePng,
                      icon: const Icon(Icons.download_rounded, size: 17),
                      label: const Text('Guardar PNG'),
                      style: TextButton.styleFrom(foregroundColor: t.cream),
                    ),
                  const Spacer(),
                  FilledButton.icon(
                    onPressed: _isExporting ? null : _shareCard,
                    style: FilledButton.styleFrom(
                      backgroundColor: t.accentPrimary,
                      foregroundColor: t.ink,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                    ),
                    icon: const Icon(Icons.share_rounded, size: 18),
                    label: Text(
                      _isExporting ? 'Generando...' : 'Compartir Story',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Fixed 360×640 (9:16) Instagram Stories canvas exported at 3x = 1080×1920 px.
class _InstagramStoryCard extends StatelessWidget {
  const _InstagramStoryCard({
    required this.summary,
    required this.theme,
  });

  final WrappedSummary summary;
  final WrappedTheme theme;

  @override
  Widget build(BuildContext context) {
    final s = summary;
    final t = theme;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [t.bgTop, t.bgBottom, t.altBottom],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _WavyLinesPainter(
                color: t.cream.withValues(alpha: 0.08),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Brand header
                Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: t.accentPrimary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.music_note_rounded,
                          size: 18, color: t.ink),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Estrella Music',
                      style: TextStyle(
                        color: t.cream,
                        fontWeight: FontWeight.w900,
                        fontSize: 15,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: t.accentSecondary,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'WRAPPED ${s.year}',
                        style: TextStyle(
                          color: t.ink,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Top artwork + hero stats
                Row(
                  children: [
                    _ScallopedArt(
                        artUri: s.topSong?.artUri ?? s.topArtist?.artUri,
                        size: 92,
                        theme: t),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${s.totalMinutes}',
                            style: TextStyle(
                              color: t.accentPrimary,
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              height: 0.95,
                            ),
                          ),
                          Text(
                            'minutos escuchados',
                            style: TextStyle(
                              color: t.cream,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: t.cream.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '${s.totalPlays} plays • ${s.uniqueArtists} artistas',
                              style: TextStyle(
                                color: t.cream,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Personality strip
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: t.accentPrimary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.auto_awesome_rounded, size: 18, color: t.ink),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          s.personality.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: t.ink,
                            fontWeight: FontWeight.w900,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Top 3 Songs Box
                if (s.topSongs.isNotEmpty)
                  _StoryRankedCard(
                    title: 'TOP CANCIONES',
                    items: s.topSongs.take(3).toList(),
                    bgColor: t.cardDark.withValues(alpha: 0.92),
                    fgColor: t.cream,
                    accentColor: t.accentPrimary,
                    theme: t,
                  ),
                const SizedBox(height: 10),

                // Top 3 Artists Box
                if (s.topArtists.isNotEmpty)
                  _StoryRankedCard(
                    title: 'TOP ARTISTAS',
                    items: s.topArtists.take(3).toList(),
                    bgColor: t.accentSecondary,
                    fgColor: t.ink,
                    accentColor: t.ink,
                    circularArt: true,
                    theme: t,
                  ),

                const Spacer(),

                // Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      s.topAlbum != null
                          ? 'Álbum #1: ${s.topAlbum!.title}'
                          : 'Estrella Music ${s.year}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: t.cream.withValues(alpha: 0.78),
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'estrella.music',
                      style: TextStyle(
                        color: t.accentPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StoryRankedCard extends StatelessWidget {
  const _StoryRankedCard({
    required this.title,
    required this.items,
    required this.bgColor,
    required this.fgColor,
    required this.accentColor,
    required this.theme,
    this.circularArt = false,
  });

  final String title;
  final List<WrappedRankedItem> items;
  final Color bgColor;
  final Color fgColor;
  final Color accentColor;
  final WrappedTheme theme;
  final bool circularArt;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: accentColor,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.9,
            ),
          ),
          const SizedBox(height: 6),
          for (int i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(height: 6),
            Row(
              children: [
                SizedBox(
                  width: 16,
                  child: Text(
                    '${i + 1}',
                    style: TextStyle(
                      color: accentColor,
                      fontWeight: FontWeight.w900,
                      fontSize: 13,
                    ),
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(circularArt ? 999 : 6),
                  child: SizedBox(
                    width: 30,
                    height: 30,
                    child: _NetArt(artUri: items[i].artUri, theme: theme),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    items[i].title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: fgColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 12.5,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '${items[i].plays}x',
                  style: TextStyle(
                    color: fgColor.withValues(alpha: 0.72),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ─── Reusable Visual Primitives & Painters ───────────────────────────────────
class _TagPill extends StatelessWidget {
  const _TagPill({
    required this.text,
    required this.backgroundColor,
    required this.inkColor,
  });
  final String text;
  final Color backgroundColor;
  final Color inkColor;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.02,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: inkColor,
            fontWeight: FontWeight.w900,
            fontSize: 16.5,
          ),
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill(this.text, {required this.theme, this.color});
  final String text;
  final WrappedTheme theme;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
      decoration: BoxDecoration(
        color: color ?? theme.cream,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: theme.ink,
          fontWeight: FontWeight.w800,
          fontSize: 12.5,
        ),
      ),
    );
  }
}

class _StarburstBadge extends StatelessWidget {
  const _StarburstBadge({
    required this.label,
    required this.color,
    required this.inkColor,
  });
  final String label;
  final Color color;
  final Color inkColor;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _ScallopClipper(waves: 10, depth: 0.12),
      child: Container(
        width: 48,
        height: 48,
        color: color,
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: inkColor,
              fontWeight: FontWeight.w900,
              fontSize: 20,
            ),
          ),
        ),
      ),
    );
  }
}

class _ScallopedArt extends StatelessWidget {
  const _ScallopedArt({
    required this.artUri,
    required this.size,
    required this.theme,
  });
  final Uri? artUri;
  final double size;
  final WrappedTheme theme;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _ScallopClipper(waves: 9, depth: 0.08),
      child: SizedBox(
        width: size,
        height: size,
        child: _NetArt(artUri: artUri, theme: theme),
      ),
    );
  }
}

class _NetArt extends StatelessWidget {
  const _NetArt({required this.artUri, required this.theme});
  final Uri? artUri;
  final WrappedTheme theme;

  @override
  Widget build(BuildContext context) {
    final url = artUri?.toString() ?? '';
    if (url.isEmpty || !url.startsWith('http')) {
      return Container(
        color: theme.cardDark,
        child: Icon(Icons.music_note_rounded, color: theme.cream, size: 28),
      );
    }
    return CachedNetworkImage(
      imageUrl: url,
      fit: BoxFit.cover,
      errorWidget: (_, __, ___) => Container(
        color: theme.cardDark,
        child: Icon(Icons.music_note_rounded, color: theme.cream),
      ),
    );
  }
}

class _DesktopNavCircleButton extends StatelessWidget {
  const _DesktopNavCircleButton({
    required this.icon,
    required this.enabled,
    required this.theme,
    required this.onTap,
  });

  final IconData icon;
  final bool enabled;
  final WrappedTheme theme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: enabled ? onTap : null,
      style: IconButton.styleFrom(
        backgroundColor: theme.cardDark,
        foregroundColor: theme.cream,
        disabledBackgroundColor: theme.cardDark.withValues(alpha: 0.35),
        fixedSize: const Size(48, 48),
      ),
      icon: Icon(icon, size: 28),
    );
  }
}

class _ScallopClipper extends CustomClipper<Path> {
  _ScallopClipper({this.waves = 8, this.depth = 0.09});
  final int waves;
  final double depth;

  @override
  Path getClip(Size size) {
    final path = Path();
    final cx = size.width / 2;
    final cy = size.height / 2;
    final baseR = math.min(cx, cy) * (1 - depth);
    final amp = math.min(cx, cy) * depth;
    const steps = 180;
    for (int i = 0; i <= steps; i++) {
      final t = (i / steps) * 2 * math.pi;
      final r = baseR + amp * math.sin(waves * t);
      final x = cx + r * math.cos(t);
      final y = cy + r * math.sin(t);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _SunburstPainter extends CustomPainter {
  _SunburstPainter({
    required this.color,
    this.rays = 10,
    this.rotation = 0,
  });
  final Color color;
  final int rays;
  final double rotation;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.48);
    final radius = math.max(size.width, size.height) * 0.9;
    final paint = Paint()..color = color;
    final step = (2 * math.pi) / (rays * 2);
    for (int i = 0; i < rays; i++) {
      final a1 = rotation + i * 2 * step;
      final a2 = a1 + step;
      final path = Path()
        ..moveTo(center.dx, center.dy)
        ..lineTo(
            center.dx + radius * math.cos(a1), center.dy + radius * math.sin(a1))
        ..lineTo(
            center.dx + radius * math.cos(a2), center.dy + radius * math.sin(a2))
        ..close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SunburstPainter oldDelegate) =>
      oldDelegate.rotation != rotation || oldDelegate.color != color;
}

class _VinylGroovesPainter extends CustomPainter {
  _VinylGroovesPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxR = math.min(size.width, size.height) / 2;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    for (double r = maxR * 0.58; r < maxR - 4; r += 6) {
      canvas.drawCircle(center, r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ClockDialPainter extends CustomPainter {
  _ClockDialPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerR = math.min(size.width, size.height) / 2;
    final paint = Paint()
      ..color = color
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3;

    for (int i = 0; i < 60; i++) {
      final angle = (i / 60) * 2 * math.pi - math.pi / 2;
      final isMajor = i % 5 == 0;
      final innerR = outerR - (isMajor ? 22 : 12);
      canvas.drawLine(
        Offset(center.dx + innerR * math.cos(angle),
            center.dy + innerR * math.sin(angle)),
        Offset(center.dx + outerR * math.cos(angle),
            center.dy + outerR * math.sin(angle)),
        paint..strokeWidth = isMajor ? 4 : 2.2,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ClockDialPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _WavyLinesPainter extends CustomPainter {
  _WavyLinesPainter({required this.color, this.phase = 0});
  final Color color;
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5;

    for (double y = 16; y < size.height; y += 26) {
      final path = Path()..moveTo(0, y);
      for (double x = 0; x <= size.width; x += 8) {
        path.lineTo(x, y + 6 * math.sin(x * 0.08 + phase));
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WavyLinesPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.color != color;
}

class _ZigZagPainter extends CustomPainter {
  _ZigZagPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    for (double y = 14; y < size.height; y += 28) {
      final path = Path()..moveTo(0, y);
      bool up = true;
      for (double x = 18; x <= size.width + 18; x += 18) {
        path.lineTo(x, up ? y - 8 : y + 8);
        up = !up;
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ZigZagPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _ConcentricRingsPainter extends CustomPainter {
  _ConcentricRingsPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxR = math.min(size.width, size.height) / 2;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9;

    for (double r = maxR * 0.56; r <= maxR; r += 18) {
      canvas.drawCircle(center, r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ConcentricRingsPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _DiagonalStripesPainter extends CustomPainter {
  _DiagonalStripesPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 10;
    for (double x = -size.height; x < size.width + size.height; x += 26) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x + size.height * 0.5, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DiagonalStripesPainter oldDelegate) =>
      oldDelegate.color != color;
}
