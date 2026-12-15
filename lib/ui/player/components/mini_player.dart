import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import 'package:estrella_music/generated/l10n.dart';
import 'package:estrella_music/ui/player/player_controller.dart';
import 'package:estrella_music/ui/widgets/songinfo_bottom_sheet.dart';
import 'package:estrella_music/utils/helpers/music_share_manager.dart';
import '/ui/widgets/image_widget.dart';
import 'animated_play_button.dart';
import '/ui/screens/Settings/settings_screen_controller.dart';
import '/ui/screens/Home/home_screen_controller.dart';
import '/ui/widgets/custom_marquee.dart';

/// Material 3 Expressive mini-player.
/// Modern floating card-style anchored docked bar with top-rounded corners,
/// circular filled action buttons, and drag handles.
class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<PlayerController>();

    return Obx(() {
      final song = ctrl.currentSong.value;
      if (song == null || !ctrl.isPlayerpanelTopVisible.value) {
        return const SizedBox.shrink();
      }
      return _MiniPlayerContent(song: song, ctrl: ctrl);
    });
  }
}

class _MiniPlayerContent extends StatelessWidget {
  final dynamic song;
  final PlayerController ctrl;

  const _MiniPlayerContent({required this.song, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth > 800;

    return Obx(() {
      final isBottomNavBarEnabled =
          Get.find<SettingsScreenController>().isBottomNavBarEnabled.isTrue;
      bool isHomeOnTop = false;
      if (Get.isRegistered<HomeScreenController>()) {
        isHomeOnTop = Get.find<HomeScreenController>().isHomeSreenOnTop.isTrue;
      }
      final isBottomNavBarVisible =
          isBottomNavBarEnabled && isHomeOnTop && ctrl.isPanelGTHOpened.isFalse;

      final bottomPadding =
          isBottomNavBarVisible ? 0.0 : MediaQuery.of(context).padding.bottom;

      if (isWideScreen) {
        return _DesktopMiniPlayer(
          song: song,
          ctrl: ctrl,
          screenWidth: screenWidth,
        );
      }

      // Default Mobile Layout
      const playerHeight = 74.0;
      final totalHeight = playerHeight + bottomPadding;

      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: ctrl.playerPanelController.open,
        onHorizontalDragEnd: (details) {
          if ((details.primaryVelocity ?? 0) < 0) ctrl.next();
          if ((details.primaryVelocity ?? 0) > 0) ctrl.prev();
        },
        child: Container(
          width: screenWidth,
          height: totalHeight,
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                offset: const Offset(0, -4),
                blurRadius: 12,
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.only(bottom: bottomPadding),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Drag Handle (Top center indicator)
                Positioned(
                  top: 5,
                  left: (screenWidth - 36) / 2,
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color:
                          colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),

                // Progress bar (Top edge of card)
                Positioned(
                  top: 0,
                  left: 16,
                  right: 16,
                  height: 2.5,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(1.25),
                    child: GetX<PlayerController>(
                      builder: (c) {
                        final total =
                            c.progressBarStatus.value.total.inMilliseconds;
                        final current =
                            c.progressBarStatus.value.current.inMilliseconds;
                        final pct =
                            total > 0 ? (current / total).clamp(0.0, 1.0) : 0.0;
                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            ColoredBox(
                              color: colorScheme.outlineVariant
                                  .withValues(alpha: 0.2),
                            ),
                            FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: pct,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: colorScheme.primary,
                                  borderRadius: BorderRadius.circular(1.25),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),

                // Main Content
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: Row(
                    children: [
                      // Album Art with double outline & drop shadow
                      Hero(
                        tag: 'mini_art_${song.id}',
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: colorScheme.outlineVariant
                                  .withValues(alpha: 0.35),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(9),
                            child: ImageWidget(size: 46, song: song),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),

                      // Title + Artist info
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Marquee(
                              id: song.id.toString(),
                              child: Text(
                                song.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  color: colorScheme.onSurface,
                                  fontSize: 14.5,
                                  letterSpacing: -0.1,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              song.artist ?? '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant
                                    .withValues(alpha: 0.8),
                                fontWeight: FontWeight.w600,
                                fontSize: 11.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),

                      // Elegant Action Row
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Obx(
                            () => IconButton(
                              onPressed: ctrl.toggleFavourite,
                              icon: Icon(
                                ctrl.isCurrentSongFav.isTrue
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                color: ctrl.isCurrentSongFav.isTrue
                                    ? colorScheme.error
                                    : colorScheme.onSurfaceVariant,
                                size: 24,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),

                          // Circular action backdrop for Play Button
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: colorScheme.primaryContainer,
                              boxShadow: [
                                BoxShadow(
                                  color: colorScheme.primary
                                      .withValues(alpha: 0.15),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Center(
                              child: AnimatedPlayButton(
                                iconSize: 26,
                                iconColor: colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ),

                          const SizedBox(width: 6),
                          IconButton(
                            onPressed: ctrl.next,
                            icon: Icon(
                              Icons.skip_next_rounded,
                              color: colorScheme.onSurface,
                              size: 28,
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
        ),
      );
    });
  }
}

class _DesktopMiniPlayer extends StatelessWidget {
  const _DesktopMiniPlayer({
    required this.song,
    required this.ctrl,
    required this.screenWidth,
  });

  final dynamic song;
  final PlayerController ctrl;
  final double screenWidth;

  String _fmt(Duration d) {
    final totalSecs = d.inSeconds.clamp(0, 86400);
    final hours = totalSecs ~/ 3600;
    final mins = (totalSecs % 3600) ~/ 60;
    final secs = totalSecs % 60;
    if (hours > 0) {
      return '$hours:${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }
    return '$mins:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return SizedBox(
      width: screenWidth,
      height: 92.0,
      child: Container(
        color: cs.surface,
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // ── Top Row: Interactive Seek Bar with Timestamps ──────────────
            GetX<PlayerController>(
              builder: (c) {
                final totalMs =
                    c.progressBarStatus.value.total.inMilliseconds;
                final currentMs =
                    c.progressBarStatus.value.current.inMilliseconds;
                final safeTotal = totalMs > 0 ? totalMs.toDouble() : 1.0;
                final safeCurrent =
                    currentMs.toDouble().clamp(0.0, safeTotal);

                return SizedBox(
                  height: 22,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 44,
                        child: Text(
                          _fmt(c.progressBarStatus.value.current),
                          style: tt.labelSmall?.copyWith(
                            color: cs.onSurfaceVariant,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                      Expanded(
                        child: SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackHeight: 7,
                            activeTrackColor: cs.onSurface.withValues(alpha: 0.88),
                            inactiveTrackColor:
                                cs.onSurface.withValues(alpha: 0.14),
                            thumbColor: cs.onSurface,
                            overlayShape: const RoundSliderOverlayShape(
                              overlayRadius: 12,
                            ),
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 7,
                              pressedElevation: 2,
                            ),
                          ),
                          child: Slider(
                            value: safeCurrent,
                            min: 0.0,
                            max: safeTotal,
                            onChanged: totalMs > 0
                                ? (val) => c.seek(
                                    Duration(milliseconds: val.round()))
                                : null,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 44,
                        child: Text(
                          _fmt(c.progressBarStatus.value.total),
                          textAlign: TextAlign.right,
                          style: tt.labelSmall?.copyWith(
                            color: cs.onSurfaceVariant,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            // ── Bottom Row: Song Info | Center Transport | Right Tools ──────
            Row(
              children: [
                // Left: Album art + Title/Artist
                Expanded(
                  flex: 3,
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: ctrl.playerPanelController.open,
                      child: Row(
                        children: [
                          Hero(
                            tag: 'mini_art_${song.id}',
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: ImageWidget(size: 46, song: song),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Marquee(
                                  id: song.id.toString(),
                                  child: Text(
                                    song.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: tt.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: cs.onSurface,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  song.artist ?? '',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: tt.bodySmall?.copyWith(
                                    color: cs.onSurfaceVariant,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Center: Quick group + Prev + Play/Pause Pill + Next
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: 36,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: cs.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: cs.outlineVariant.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _MiniIconBtn(
                            icon: Icons.share_rounded,
                            onTap: () {
                              MusicShareManager.shareSong(
                                song.id,
                                title: song.title,
                                artist: song.artist,
                              );
                            },
                          ),
                          Obx(() => _MiniIconBtn(
                                icon: ctrl.isCurrentSongFav.isTrue
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                color: ctrl.isCurrentSongFav.isTrue
                                    ? cs.error
                                    : null,
                                onTap: ctrl.toggleFavourite,
                              )),
                          _MiniIconBtn(
                            icon: Icons.more_vert_rounded,
                            onTap: () {
                              final scaffoldCtx =
                                  ctrl.homeScaffoldkey.currentContext ??
                                      context;
                              showModalBottomSheet(
                                constraints:
                                    const BoxConstraints(maxWidth: 500),
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(14)),
                                ),
                                isScrollControlled: true,
                                context: scaffoldCtx,
                                builder: (_) => SongInfoBottomSheet(song),
                              ).whenComplete(
                                  () => Get.delete<SongInfoController>());
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    _MiniIconBtn(
                      icon: Icons.skip_previous_rounded,
                      iconSize: 24,
                      onTap: ctrl.prev,
                    ),
                    const SizedBox(width: 6),
                    Obx(() {
                      final state = ctrl.buttonState.value;
                      final isPlaying = state == PlayButtonState.playing;
                      final isLoading = state == PlayButtonState.loading;
                      return FilledButton.tonalIcon(
                        onPressed: ctrl.playPause,
                        style: FilledButton.styleFrom(
                          backgroundColor: cs.primaryContainer,
                          foregroundColor: cs.onPrimaryContainer,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 10),
                          minimumSize: const Size(0, 42),
                          shape: const StadiumBorder(),
                        ),
                        icon: isLoading
                            ? SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: cs.onPrimaryContainer,
                                ),
                              )
                            : Icon(
                                isPlaying
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                                size: 22,
                              ),
                        label: Text(
                          isPlaying ? 'Pausar' : S.current.play,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13.5,
                          ),
                        ),
                      );
                    }),
                    const SizedBox(width: 6),
                    _MiniIconBtn(
                      icon: Icons.skip_next_rounded,
                      iconSize: 24,
                      onTap: ctrl.next,
                    ),
                  ],
                ),

                // Right: Queue, Lyrics, Shuffle, Repeat, Volume, Expand
                Expanded(
                  flex: 3,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _SquareActionBtn(
                        icon: Icons.queue_music_rounded,
                        onTap: () =>
                            ctrl.homeScaffoldkey.currentState?.openEndDrawer(),
                      ),
                      const SizedBox(width: 6),
                      _SquareActionBtn(
                        icon: Icons.lyrics_outlined,
                        onTap: ctrl.playerPanelController.open,
                      ),
                      const SizedBox(width: 6),
                      Obx(() => _SquareActionBtn(
                            icon: Icons.shuffle_rounded,
                            active: ctrl.isShuffleModeEnabled.isTrue,
                            onTap: ctrl.toggleShuffleMode,
                          )),
                      const SizedBox(width: 6),
                      Obx(() => _SquareActionBtn(
                            icon: Icons.repeat_rounded,
                            active: ctrl.isLoopModeEnabled.isTrue,
                            onTap: ctrl.toggleLoopMode,
                          )),
                      const SizedBox(width: 6),
                      Obx(() => _SquareActionBtn(
                            icon: ctrl.volume.value == 0
                                ? Icons.volume_off_rounded
                                : Icons.volume_up_rounded,
                            active: ctrl.volume.value == 0,
                            onTap: () {
                              if (ctrl.volume.value == 0) {
                                ctrl.setVolume(100);
                              } else {
                                ctrl.setVolume(0);
                              }
                            },
                          )),
                      const SizedBox(width: 6),
                      _SquareActionBtn(
                        icon: Icons.open_in_full_rounded,
                        onTap: ctrl.playerPanelController.open,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniIconBtn extends StatelessWidget {
  const _MiniIconBtn({
    required this.icon,
    required this.onTap,
    this.iconSize = 18,
    this.color,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double iconSize;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return IconButton(
      onPressed: onTap,
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
      icon: Icon(
        icon,
        size: iconSize,
        color: color ?? cs.onSurfaceVariant,
      ),
    );
  }
}

class _SquareActionBtn extends StatefulWidget {
  const _SquareActionBtn({
    required this.icon,
    required this.onTap,
    this.active = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool active;

  @override
  State<_SquareActionBtn> createState() => _SquareActionBtnState();
}

class _SquareActionBtnState extends State<_SquareActionBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bg = widget.active
        ? cs.primaryContainer
        : (_hovered ? cs.surfaceContainerHighest : cs.surfaceContainerHigh);
    final fg = widget.active
        ? cs.onPrimaryContainer
        : (_hovered ? cs.onSurface : cs.onSurfaceVariant);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: widget.active
                  ? cs.primary.withValues(alpha: 0.4)
                  : cs.outlineVariant.withValues(alpha: 0.25),
            ),
          ),
          child: Icon(widget.icon, size: 18, color: fg),
        ),
      ),
    );
  }
}
