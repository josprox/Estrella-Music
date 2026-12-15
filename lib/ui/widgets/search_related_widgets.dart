import 'package:audio_service/audio_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import 'package:estrella_music/ui/screens/Search/search_result_screen_controller.dart';
import '/models/album.dart';
import '/models/artist.dart';
import '/models/playlist.dart';
import '/ui/widgets/content_list_widget_item.dart';
import '/ui/widgets/song_list_tile.dart';
import '/ui/widgets/image_widget.dart';
import 'package:estrella_music/generated/l10n.dart';
import 'package:estrella_music/ui/player/player_controller.dart';
import 'package:estrella_music/ui/theme/app_layout.dart';

import '/ui/navigator.dart';

class ResultWidget extends StatelessWidget {
  const ResultWidget({super.key, this.isv2Used = false});
  final bool isv2Used;

  @override
  Widget build(BuildContext context) {
    final SearchResultScreenController searchResScrController =
        Get.find<SearchResultScreenController>();
    return Obx(
      () => Center(
        child: Padding(
          padding: const EdgeInsets.all(0.0),
          child: CustomScrollView(
            controller: searchResScrController.scrollController,
            physics: const BouncingScrollPhysics(),
            slivers: [
              if (!isv2Used)
                SliverToBoxAdapter(
                  child: Padding(
                    padding:
                        const EdgeInsets.only(left: 16, bottom: 8, top: 16),
                    child: Text(
                      S.current.searchRes,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ),
              if (!isv2Used)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16, bottom: 16),
                    child: Text(
                      "${S.current.for1} \"${searchResScrController.queryString.value}\"",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ),
              if (searchResScrController.isResultContentFetced.value)
                ..._buildBloomeeSlivers(context, searchResScrController)
              else
                const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator())),
              SliverPadding(
                  padding: EdgeInsets.only(
                      bottom: AppLayout.isExpanded(context) ? 40 : 200)),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildBloomeeSlivers(
      BuildContext context, SearchResultScreenController controller) {
    List<Widget> slivers = [];
    final playerController = Get.find<PlayerController>();
    final isDesktopLayout = AppLayout.isExpanded(context);
    final cs = Theme.of(context).colorScheme;

    for (dynamic item in controller.resultContent.entries) {
      final values = item.value is List ? item.value as List : [item.value];
      final nonNullValues = values.where((v) => v != null).toList();
      if (nonNullValues.isEmpty) continue;

      final key = item.key;

      // Filter out non-category keys
      if (key == "searchEndpoint" || key == "params") continue;

      slivers.add(
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(
                left: isDesktopLayout ? 24 : 20, top: 22, bottom: 12),
            child: Text(
              key,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: isDesktopLayout ? 20 : 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
            ),
          ),
        ),
      );

      if (key == "Top Result" || key == "Top result") {
        slivers.add(
          SliverPadding(
            padding: EdgeInsets.symmetric(
                horizontal: isDesktopLayout ? 24 : 16, vertical: 4),
            sliver: SliverToBoxAdapter(
              child: Align(
                alignment: Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: _TopResultCard(
                    item: nonNullValues.first,
                    playerController: playerController,
                  ),
                ),
              ),
            ),
          ),
        );
      } else if (key == "Songs" || key == "Videos" || key == "Episodes") {
        final mediaItems = nonNullValues.whereType<MediaItem>().toList();
        if (mediaItems.isNotEmpty) {
          if (isDesktopLayout) {
            slivers.add(
              SliverPadding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => Container(
                      decoration: BoxDecoration(
                        color: cs.surfaceContainerLow.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: cs.outlineVariant.withValues(alpha: 0.22),
                        ),
                      ),
                      child: Center(
                        child: SongListTile(
                          song: mediaItems[index],
                          onTap: () {
                            playerController.pushSongToQueue(mediaItems[index]);
                          },
                        ),
                      ),
                    ),
                    childCount: mediaItems.length,
                  ),
                  gridDelegate:
                      const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 540,
                    mainAxisExtent: 74,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 8,
                  ),
                ),
              ),
            );
          } else {
            slivers.add(
              SliverPadding(
                padding: const EdgeInsets.only(bottom: 12),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 2),
                        child: SongListTile(
                          song: mediaItems[index],
                          onTap: () {
                            playerController.pushSongToQueue(mediaItems[index]);
                          },
                        ),
                      );
                    },
                    childCount: mediaItems.length,
                  ),
                ),
              ),
            );
          }
        }
      } else if (key == "Albums" || key == "Podcasts") {
        final albums = nonNullValues.whereType<Album>().toList();
        if (albums.isNotEmpty) {
          slivers.add(_buildResponsiveGrid(context, albums));
        }
      } else if (key == "Playlists" ||
          key == "Featured playlists" ||
          key == "Community playlists") {
        final playlists = nonNullValues.whereType<Playlist>().toList();
        if (playlists.isNotEmpty) {
          slivers.add(_buildResponsiveGrid(context, playlists));
        }
      } else if (key.contains("Artist") || key == "Profiles") {
        final artists = nonNullValues.whereType<Artist>().toList();
        if (artists.isNotEmpty) {
          slivers.add(SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: isDesktopLayout ? 24 : 16),
            sliver: SliverToBoxAdapter(
              child: Wrap(
                spacing: isDesktopLayout ? 24 : 20,
                runSpacing: 28,
                alignment: WrapAlignment.start,
                children: artists
                    .map((a) => _buildArtistGridItem(context, a))
                    .toList(),
              ),
            ),
          ));
        }
      }
    }

    return slivers;
  }

  Widget _buildResponsiveGrid(BuildContext context, List<dynamic> items) {
    final isDesktopLayout = AppLayout.isExpanded(context);
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: isDesktopLayout ? 24 : 16),
      sliver: SliverToBoxAdapter(
        child: Wrap(
          spacing: isDesktopLayout ? 18 : 20,
          runSpacing: 24,
          alignment: WrapAlignment.start,
          children: items
              .map((i) => isDesktopLayout
                  ? ContentListItem(
                      content: i,
                      width: 158,
                      height: 222,
                      imageSize: 146,
                    )
                  : ContentListItem(content: i))
              .toList(),
        ),
      ),
    );
  }

  Widget _buildArtistGridItem(BuildContext context, Artist artist) {
    final isDesktopLayout = AppLayout.isExpanded(context);
    final size = isDesktopLayout ? 124.0 : 100.0;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Get.toNamed(ScreenNavigationSetup.artistScreen,
            id: ScreenNavigationSetup.id, arguments: [false, artist]);
      },
      child: SizedBox(
        width: size,
        child: Column(
          children: [
            ClipOval(
              child: ImageWidget(
                size: size,
                artist: artist,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              artist.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            if (artist.subscribers?.isNotEmpty == true)
              Text(
                artist.subscribers ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.6)),
              ),
          ],
        ),
      ),
    );
  }
}

class _TopResultCard extends StatefulWidget {
  const _TopResultCard({
    required this.item,
    required this.playerController,
  });

  final dynamic item;
  final PlayerController playerController;

  @override
  State<_TopResultCard> createState() => _TopResultCardState();
}

class _TopResultCardState extends State<_TopResultCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final item = widget.item;

    String title = '';
    String subtitle = '';
    String badge = '';
    Widget art;
    VoidCallback? onTap;

    if (item is Artist) {
      title = item.name;
      subtitle = item.subscribers ?? S.current.artists;
      badge = 'ARTISTA';
      art = ClipOval(child: ImageWidget(size: 76, artist: item));
      onTap = () => Get.toNamed(ScreenNavigationSetup.artistScreen,
          id: ScreenNavigationSetup.id, arguments: [false, item]);
    } else if (item is Album) {
      title = item.title;
      final artist = (item.artists != null && item.artists!.isNotEmpty)
          ? item.artists!.first['name']?.toString() ?? ''
          : '';
      subtitle = artist.isNotEmpty ? artist : 'Álbum';
      badge = item.isPodcast ? 'PODCAST' : 'ÁLBUM';
      art = ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: ImageWidget(size: 76, album: item));
      onTap = () => Get.toNamed(ScreenNavigationSetup.albumScreen,
          id: ScreenNavigationSetup.id, arguments: (item, item.browseId));
    } else if (item is Playlist) {
      title = item.title;
      subtitle = item.description ?? 'Playlist';
      badge = 'PLAYLIST';
      art = ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: ImageWidget(size: 76, playlist: item));
      onTap = () => Get.toNamed(ScreenNavigationSetup.playlistScreen,
          id: ScreenNavigationSetup.id, arguments: [item, item.playlistId]);
    } else if (item is MediaItem) {
      title = item.title;
      subtitle = item.artist ?? item.album ?? '';
      badge = 'CANCIÓN';
      art = ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: ImageWidget(size: 76, song: item));
      onTap = () => widget.playerController.pushSongToQueue(item);
    } else {
      return const SizedBox.shrink();
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _hovered
                ? cs.surfaceContainerHighest
                : cs.surfaceContainerHigh.withValues(alpha: 0.75),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _hovered
                  ? cs.primary.withValues(alpha: 0.45)
                  : cs.outlineVariant.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            children: [
              art,
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: cs.primary.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        badge,
                        style: tt.labelSmall?.copyWith(
                          color: cs.primary,
                          fontWeight: FontWeight.w800,
                          fontSize: 10,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: tt.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                    if (subtitle.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: tt.bodyMedium?.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 12),
              CircleAvatar(
                radius: 20,
                backgroundColor: cs.primary,
                child: Icon(
                  item is MediaItem
                      ? Icons.play_arrow_rounded
                      : Icons.arrow_forward_rounded,
                  color: cs.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
