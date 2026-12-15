import 'package:audio_service/audio_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import 'package:estrella_music/models/quick_picks.dart';
import 'package:estrella_music/ui/player/player_controller.dart';
import 'package:estrella_music/ui/theme/app_layout.dart';
import 'package:estrella_music/ui/widgets/desktop_section_header.dart';
import 'package:estrella_music/ui/widgets/image_widget.dart';

/// A compact, snap-to-card Home carousel on mobile, and a responsive
/// multi-card horizontal strip with scroll controls on desktop.
class SuggestedPlaylistCarousel extends StatefulWidget {
  const SuggestedPlaylistCarousel({super.key, required this.content});

  final QuickPicks content;

  @override
  State<SuggestedPlaylistCarousel> createState() =>
      _SuggestedPlaylistCarouselState();
}

class _SuggestedPlaylistCarouselState extends State<SuggestedPlaylistCarousel> {
  final ScrollController _desktopScrollController = ScrollController();

  @override
  void dispose() {
    _desktopScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.content.songList.isEmpty) return const SizedBox.shrink();
    final player = Get.find<PlayerController>();
    final isDesktopLayout = AppLayout.isExpanded(context);

    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DesktopSectionHeader(
            title: widget.content.title,
            scrollController:
                isDesktopLayout ? _desktopScrollController : null,
            scrollStep: 460,
          ),
          const SizedBox(height: 12),
          if (isDesktopLayout)
            SizedBox(
              height: 228,
              child: ListView.separated(
                controller: _desktopScrollController,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                physics: const BouncingScrollPhysics(),
                itemCount: widget.content.songList.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) => SizedBox(
                  width: 204,
                  child: _SuggestedTrackCard(
                    song: widget.content.songList[index],
                    player: player,
                    enableHover: true,
                  ),
                ),
              ),
            )
          else
            SizedBox(
              height: 230,
              child: CarouselView.weighted(
                flexWeights: const [3, 2, 1],
                itemSnapping: true,
                // CarouselView owns the tap gesture while it is settling, so
                // dispatch playback here instead of relying only on InkWell.
                onTap: (index) =>
                    player.pushSongToQueue(widget.content.songList[index]),
                children: [
                  for (final song in widget.content.songList)
                    _SuggestedTrackCard(song: song, player: player),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

String _mediaItemSubtitle(MediaItem song) {
  final artist = song.artist?.trim();
  if (artist != null && artist.isNotEmpty && artist.toLowerCase() != 'null') {
    return artist;
  }
  final podcastTitle = song.extras?['podcastTitle']?.toString().trim();
  if (podcastTitle != null &&
      podcastTitle.isNotEmpty &&
      podcastTitle.toLowerCase() != 'null') {
    return podcastTitle;
  }
  final publishDate = song.extras?['publishDate']?.toString().trim();
  final length = song.extras?['length']?.toString().trim();
  final parts = [
    if (publishDate != null && publishDate.isNotEmpty) publishDate,
    if (length != null && length.isNotEmpty) length,
  ];
  if (parts.isNotEmpty) return parts.join(' • ');
  final album = song.album?.trim();
  if (album != null && album.isNotEmpty && album.toLowerCase() != 'null') {
    return album;
  }
  return '';
}

class _SuggestedTrackCard extends StatefulWidget {
  const _SuggestedTrackCard({
    required this.song,
    required this.player,
    this.enableHover = false,
  });

  final MediaItem song;
  final PlayerController player;
  final bool enableHover;

  @override
  State<_SuggestedTrackCard> createState() => _SuggestedTrackCardState();
}

class _SuggestedTrackCardState extends State<_SuggestedTrackCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final card = Padding(
      padding: EdgeInsets.symmetric(horizontal: widget.enableHover ? 0 : 4),
      child: AnimatedScale(
        scale: widget.enableHover && _hovered ? 1.03 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: Material(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(18),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => widget.player.pushSongToQueue(widget.song),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Hero(
                  tag: 'suggested-${widget.song.id}',
                  // These cards are wider than regular list artwork. Do not use
                  // ImageWidget's 140px list cache variant or the cover looks
                  // soft while the selected card expands.
                  child: ImageWidget(
                    song: widget.song,
                    size: 240,
                    isPlayerArtImage: true,
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: .86)
                      ],
                      stops: const [0.36, 1],
                    ),
                  ),
                ),
                Positioned(
                  left: 14,
                  right: 12,
                  bottom: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.song.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                  )),
                      Builder(builder: (context) {
                        final subtitle = _mediaItemSubtitle(widget.song);
                        if (subtitle.isEmpty) return const SizedBox.shrink();
                        return Text(subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Colors.white70,
                                    ));
                      }),
                    ],
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: AnimatedOpacity(
                    opacity: widget.enableHover ? (_hovered ? 1.0 : 0.72) : 1.0,
                    duration: const Duration(milliseconds: 180),
                    child: Icon(Icons.play_circle_fill_rounded,
                        color: Colors.white.withValues(alpha: .92), size: 34),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (!widget.enableHover) return card;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: card,
    );
  }
}
