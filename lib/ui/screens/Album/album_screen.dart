import 'dart:io';

import 'package:audio_service/audio_service.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:estrella_music/models/album.dart';
import 'package:estrella_music/models/playling_from.dart';
import 'package:estrella_music/models/thumbnail.dart';
import 'package:estrella_music/ui/widgets/playlist_album_scroll_behaviour.dart';
import 'package:estrella_music/services/storage/sqlite_store.dart';
import 'package:estrella_music/ui/widgets/custom_marquee.dart';
import 'package:estrella_music/utils/helpers/music_share_manager.dart';

import 'package:estrella_music/services/download/downloader.dart';
import 'package:estrella_music/ui/player/player_controller.dart';
import 'package:estrella_music/ui/screens/Settings/settings_screen_controller.dart';
import 'package:estrella_music/ui/widgets/loader.dart';
import 'package:estrella_music/ui/widgets/snackbar.dart';
import 'package:estrella_music/ui/widgets/song_list_tile.dart';
import 'package:estrella_music/ui/widgets/songinfo_bottom_sheet.dart';
import 'package:estrella_music/ui/widgets/sort_widget.dart';
import 'album_screen_controller.dart';
import 'package:estrella_music/generated/l10n.dart';

class AlbumScreen extends StatelessWidget {
  const AlbumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tag = key.hashCode.toString();
    final albumController = (Get.isRegistered<AlbumScreenController>(tag: tag))
        ? Get.find<AlbumScreenController>(tag: tag)
        : Get.put(AlbumScreenController(), tag: tag);
    final size = MediaQuery.of(context).size;
    final playerController = Get.find<PlayerController>();
    final landscape = size.width > size.height;
    return Scaffold(
      backgroundColor:
          size.width >= 840 ? Colors.transparent : null,
      body: NotificationListener<ScrollNotification>(
        onNotification: (ScrollNotification scrollInfo) {
          final scrollOffset = scrollInfo.metrics.pixels;

          if (landscape) {
            albumController.scrollOffset.value = 0;
          } else {
            albumController.scrollOffset.value = scrollOffset;
          }
          if (scrollOffset > 270 || (landscape && scrollOffset > 225)) {
            albumController.appBarTitleVisible.value = true;
          } else {
            albumController.appBarTitleVisible.value = false;
          }
          return true;
        },
        child: Stack(
          children: [
            Obx(
              () => albumController.isContentFetched.isTrue
                  ? Positioned(
                      top: 0,
                      right: landscape ? 0 : null,
                      child: DecoratedBox(
                        position: DecorationPosition.foreground,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Theme.of(context).canvasColor,
                              spreadRadius: 200,
                              blurRadius: 100,
                              offset: Offset(-size.height, 0),
                            ),
                            BoxShadow(
                              color: Theme.of(context).canvasColor,
                              spreadRadius: 200,
                              blurRadius: 100,
                              offset: Offset(
                                  0, landscape ? size.height : size.width + 80),
                            )
                          ],
                        ),
                        child: _buildAlbumCoverImage(
                          context,
                          album: albumController.album.value,
                          songList: albumController.songList,
                          landscape: landscape,
                          size: size,
                        ),
                      ))
                  : SizedBox(
                      height: size.width,
                      width: size.width,
                    ),
            ),
            Column(
              children: [
                SafeArea(
                  bottom: false,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    height: kToolbarHeight,
                    child: Row(
                      children: [
                        IconButton(
                          tooltip: S.current.back,
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          icon: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Theme.of(context)
                                  .colorScheme
                                  .surface
                                  .withAlpha(140),
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: 18,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Obx(
                            () => Marquee(
                              delay: const Duration(milliseconds: 300),
                              duration: const Duration(seconds: 5),
                              id: "${albumController.album.value.title.hashCode.toString()}_appbar",
                              child: Text(
                                albumController.appBarTitleVisible.isTrue
                                    ? albumController.album.value.title
                                    : "",
                                maxLines: 1,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ),
                          ),
                        ),
                        // Offline banner chip
                        Obx(() => albumController.isOffline.isTrue
                            ? const Padding(
                                padding: EdgeInsets.only(right: 8),
                                child: Chip(
                                  label: Text('Sin conexión',
                                      style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600)),
                                  avatar:
                                      Icon(Icons.wifi_off_rounded, size: 14),
                                  visualDensity: VisualDensity.compact,
                                  padding: EdgeInsets.zero,
                                ),
                              )
                            : const SizedBox.shrink()),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 800,
                      ),
                      child: Obx(
                        () => ScrollConfiguration(
                          behavior: PlaylistAlbumScrollBehaviour(),
                          child: ListView.builder(
                            padding: EdgeInsets.only(
                              top: albumController.isSearchingOn.isTrue
                                  ? 0
                                  : landscape
                                      ? 150
                                      : 200,
                              bottom: 200,
                            ),
                            itemCount: albumController.songList.isEmpty
                                ? 4
                                : albumController.songList.length + 3,
                            itemBuilder: (_, index) {
                              if (index == 0) {
                                return Padding(
                                  padding: EdgeInsets.only(
                                      left:
                                          GetPlatform.isDesktop ? 15.0 : 10.0),
                                  child: SizedBox(
                                      height: 44,
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          children: [
                                          // Bookmark button
                                          Obx(() => IconButton(
                                              tooltip: albumController
                                                      .isAddedToLibrary.isFalse
                                                  ? S.current.addToLibrary
                                                  : S.current.removeFromLibrary,
                                              splashRadius: 10,
                                              onPressed: () {
                                                final add = albumController
                                                    .isAddedToLibrary.isFalse;
                                                albumController
                                                    .addNremoveFromLibrary(
                                                        albumController
                                                            .album.value,
                                                        add: add)
                                                    .then((value) {
                                                  if (!context.mounted) return;
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(snackbar(
                                                          context,
                                                          value
                                                              ? add
                                                                  ? S.current
                                                                      .albumBookmarkAddAlert
                                                                  : S.current
                                                                      .albumBookmarkRemoveAlert
                                                              : S.current
                                                                  .operationFailed,
                                                          size: SanckBarSize
                                                              .MEDIUM));
                                                });
                                              },
                                              icon: Icon(albumController
                                                      .isAddedToLibrary.isFalse
                                                  ? Icons.bookmark_add
                                                  : Icons.bookmark_added))),
                                          // Play button
                                          IconButton(
                                              tooltip: S.current.play,
                                              onPressed: () {
                                                playerController
                                                    .playPlayListSong(
                                                        List<MediaItem>.from(
                                                            albumController
                                                                .songList),
                                                        0,
                                                        playfrom: PlaylingFrom(
                                                            name:
                                                                albumController
                                                                    .album
                                                                    .value
                                                                    .title,
                                                            type:
                                                                PlaylingFromType
                                                                    .ALBUM));
                                              },
                                              icon: Icon(
                                                Icons.play_circle,
                                                color: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium!
                                                    .color,
                                              )),
                                          // Enqueue button
                                          IconButton(
                                              tooltip:
                                                  S.current.enqueueAlbumSongs,
                                              onPressed: () {
                                                Get.find<PlayerController>()
                                                    .enqueueSongList(
                                                        albumController.songList
                                                            .toList())
                                                    .whenComplete(() {
                                                  if (context.mounted) {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(snackbar(
                                                            context,
                                                            S.current
                                                                .songEnqueueAlert,
                                                            size: SanckBarSize
                                                                .MEDIUM));
                                                  }
                                                });
                                              },
                                              icon: Icon(
                                                Icons.merge,
                                                color: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium!
                                                    .color,
                                              )),
                                          // Download button
                                          GetX<Downloader>(
                                              builder: (controller) {
                                            final id = albumController
                                                .album.value.browseId;
                                            return IconButton(
                                              tooltip:
                                                  S.current.downloadAlbumSongs,
                                              onPressed: () {
                                                if (albumController
                                                    .isDownloaded.isTrue) {
                                                  return;
                                                }
                                                controller.downloadPlaylist(
                                                    id,
                                                    albumController.songList
                                                        .toList());
                                              },
                                              icon: albumController
                                                      .isDownloaded.isTrue
                                                  ? const Icon(
                                                      Icons.download_done)
                                                  : controller.playlistQueue
                                                              .containsKey(
                                                                  id) &&
                                                          controller
                                                                  .currentPlaylistId
                                                                  .toString() ==
                                                              id
                                                      ? Stack(
                                                          children: [
                                                            Center(
                                                                child: Text(
                                                                    "${controller.playlistDownloadingProgress.value}/${albumController.songList.length}",
                                                                    style: Theme.of(
                                                                            context)
                                                                        .textTheme
                                                                        .titleMedium!
                                                                        .copyWith(
                                                                            fontSize:
                                                                                10,
                                                                            fontWeight:
                                                                                FontWeight.bold))),
                                                            const Center(
                                                                child:
                                                                    AppLoadingIndicator(
                                                              dimension: 30,
                                                            ))
                                                          ],
                                                        )
                                                      : controller.playlistQueue
                                                              .containsKey(id)
                                                          ? const Stack(
                                                              children: [
                                                                Center(
                                                                    child: Icon(
                                                                  Icons
                                                                      .hourglass_bottom,
                                                                  size: 20,
                                                                )),
                                                                Center(
                                                                    child:
                                                                        AppLoadingIndicator(
                                                                  dimension: 30,
                                                                ))
                                                              ],
                                                            )
                                                          : const Icon(
                                                              Icons.download),
                                            );
                                          }),
                                          IconButton(
                                              tooltip: S.current.shareAlbum,
                                              visualDensity:
                                                  const VisualDensity(
                                                      vertical: -3),
                                              splashRadius: 10,
                                              onPressed: () {
                                                MusicShareManager.shareAlbum(
                                                    albumController.album.value
                                                            .audioPlaylistId ??
                                                        '',
                                                    albumTitle: albumController
                                                        .album.value.title);
                                              },
                                              icon: const Icon(
                                                Icons.share,
                                                size: 20,
                                              )),
                                        ],
                                      ),
                                    )),
                                );
                              } else if (index == 1) {
                                return buildTitleSubTitle(
                                    context, albumController);
                              } else if (index == 2) {
                                return SizedBox(
                                    height: albumController.isSearchingOn.isTrue
                                        ? 60
                                        : 40,
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          left: 15.0, right: 10),
                                      child: Obx(
                                        () => SortWidget(
                                          tag: albumController
                                              .album.value.browseId,
                                          screenController: albumController,
                                          isSearchFeatureRequired: true,
                                          itemCountTitle:
                                              "${albumController.songList.length}",
                                          itemIcon: Icons.music_note,
                                          titleLeftPadding: 9,
                                          requiredSortTypes:
                                              buildSortTypeSet(false, true),
                                          onSort: albumController.onSort,
                                          onSearch: albumController.onSearch,
                                          onSearchClose:
                                              albumController.onSearchClose,
                                          onSearchStart:
                                              albumController.onSearchStart,
                                          startAdditionalOperation:
                                              albumController
                                                  .startAdditionalOperation,
                                          selectAll: albumController.selectAll,
                                          performAdditionalOperation:
                                              albumController
                                                  .performAdditionalOperation,
                                          cancelAdditionalOperation:
                                              albumController
                                                  .cancelAdditionalOperation,
                                        ),
                                      ),
                                    ));
                              } else if (albumController
                                      .isContentFetched.isFalse ||
                                  albumController.songList.isEmpty) {
                                return SizedBox(
                                  height: 300,
                                  child: Center(
                                    child:
                                        albumController.isContentFetched.isFalse
                                            ? const AppLoadingIndicator()
                                            : Text(
                                                S.current.emptyPlaylist,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleSmall,
                                              ),
                                  ),
                                );
                              }

                              return Padding(
                                padding:
                                    const EdgeInsets.only(left: 20.0, right: 5),
                                child: Obx(() {
                                  final song =
                                      albumController.songList[index - 3];
                                  final isDownloaded =
                                      SqliteStore.box('SongDownloads')
                                          .containsKey(song.id);
                                  final isOffline =
                                      albumController.isOffline.isTrue;
                                  final disabled = isOffline && !isDownloaded;
                                  return Opacity(
                                    opacity: disabled ? 0.38 : 1.0,
                                    child: AbsorbPointer(
                                      absorbing: disabled,
                                      child: SongListTile(
                                          onTap: () {
                                            playerController.playPlayListSong(
                                                List<MediaItem>.from(
                                                    albumController.songList),
                                                index - 3,
                                                playfrom: PlaylingFrom(
                                                    name: albumController
                                                        .album.value.title,
                                                    type: PlaylingFromType
                                                        .ALBUM));
                                          },
                                          song: song,
                                          isPlaylistOrAlbum: true,
                                          thumbReplacementWithIndex: true,
                                          index: index - 2),
                                    ),
                                  );
                                }),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTitleSubTitle(
      BuildContext context, AlbumScreenController albumController) {
    final title = albumController.album.value.title;
    final description = albumController.album.value.description;
    final artists =
        albumController.album.value.artists?.map((e) => e['name']).join(", ") ??
            "";
    return AnimatedBuilder(
      animation: albumController.animationController,
      builder: (context, child) {
        return SizedBox(
          height: albumController.heightAnimation.value,
          child: Transform.scale(
              scale: albumController.scaleAnimation.value, child: child),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(left: 25.0, bottom: 10, right: 30),
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Marquee(
                delay: const Duration(milliseconds: 300),
                duration: const Duration(seconds: 5),
                id: title.hashCode.toString(),
                child: Text(
                  title.length > 50 ? title.substring(0, 50) : title,
                  maxLines: 1,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge!
                      .copyWith(fontSize: 30),
                ),
              ),
              Text(
                description ?? "",
                maxLines: 1,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Marquee(
                  delay: const Duration(milliseconds: 300),
                  duration: const Duration(seconds: 5),
                  id: artists.hashCode.toString(),
                  child: Text(
                    artists,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future openBottomSheet(BuildContext context, MediaItem song) {
    return showModalBottomSheet(
      constraints: const BoxConstraints(maxWidth: 500),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(10.0)),
      ),
      isScrollControlled: true,
      context: context,
      builder: (context) => SongInfoBottomSheet(song),
    ).whenComplete(() => Get.delete<SongInfoController>());
  }

  Widget _buildAlbumCoverImage(
    BuildContext context, {
    required Album album,
    required List<MediaItem> songList,
    required bool landscape,
    required Size size,
  }) {
    var rawUrl = album.thumbnailUrl;
    if (rawUrl.isEmpty && songList.isNotEmpty) {
      rawUrl = songList.first.artUri?.toString() ?? '';
    }

    final isFile = rawUrl.startsWith('file://') || rawUrl.startsWith('/');
    if (isFile) {
      String filePath = rawUrl;
      if (rawUrl.startsWith('file://')) {
        try {
          filePath = Uri.parse(rawUrl).toFilePath();
        } catch (_) {
          filePath = rawUrl.replaceFirst(RegExp(r'^file://+'), '/');
        }
      }
      final file = File(filePath);
      if (file.existsSync()) {
        return Image.file(
          file,
          fit: landscape ? BoxFit.fitHeight : BoxFit.fitWidth,
          width: landscape ? null : size.width,
          height: landscape ? size.height : null,
          errorBuilder: (_, __, ___) => Container(
            width: landscape ? null : size.width,
            height: landscape ? size.height : size.width,
            color: Theme.of(context).canvasColor,
          ),
        );
      }
    }

    final supportDir = Get.isRegistered<SettingsScreenController>()
        ? Get.find<SettingsScreenController>().supportDirPath
        : '';
    if (supportDir.isNotEmpty) {
      if (album.browseId.isNotEmpty) {
        final albumThumb = File('$supportDir/thumbnails/${album.browseId}.png');
        if (albumThumb.existsSync()) {
          return Image.file(
            albumThumb,
            fit: landscape ? BoxFit.fitHeight : BoxFit.fitWidth,
            width: landscape ? null : size.width,
            height: landscape ? size.height : null,
            errorBuilder: (_, __, ___) => Container(
              width: landscape ? null : size.width,
              height: landscape ? size.height : size.width,
              color: Theme.of(context).canvasColor,
            ),
          );
        }
      }
      if (songList.isNotEmpty) {
        final firstSongThumb =
            File('$supportDir/thumbnails/${songList.first.id}.png');
        if (firstSongThumb.existsSync()) {
          return Image.file(
            firstSongThumb,
            fit: landscape ? BoxFit.fitHeight : BoxFit.fitWidth,
            width: landscape ? null : size.width,
            height: landscape ? size.height : null,
            errorBuilder: (_, __, ___) => Container(
              width: landscape ? null : size.width,
              height: landscape ? size.height : size.width,
              color: Theme.of(context).canvasColor,
            ),
          );
        }
      }
    }

    if (rawUrl.isEmpty ||
        rawUrl.startsWith('data:') ||
        rawUrl.startsWith('file:')) {
      return Container(
        width: landscape ? null : size.width,
        height: landscape ? size.height : size.width,
        color: Theme.of(context).canvasColor,
      );
    }

    return CachedNetworkImage(
      imageUrl: Thumbnail(rawUrl).extraHigh,
      fit: landscape ? BoxFit.fitHeight : BoxFit.fitWidth,
      width: landscape ? null : size.width,
      height: landscape ? size.height : null,
      errorWidget: (_, __, ___) => Container(
        width: landscape ? null : size.width,
        height: landscape ? size.height : size.width,
        color: Theme.of(context).canvasColor,
      ),
    );
  }
}
