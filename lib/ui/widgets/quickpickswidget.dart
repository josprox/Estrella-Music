import 'package:flutter/gestures.dart' show kSecondaryMouseButton;
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '/models/quick_picks.dart';
import 'package:estrella_music/ui/player/player_controller.dart';
import 'image_widget.dart';
import 'hover_card_wrapper.dart';
import 'songinfo_bottom_sheet.dart';
import 'package:estrella_music/utils/localization/l10n_extensions.dart';
import 'package:estrella_music/ui/theme/app_layout.dart';
import 'desktop_section_header.dart';
import 'song_status_badges.dart';

class QuickPicksWidget extends StatefulWidget {
  const QuickPicksWidget(
      {super.key, required this.content, this.scrollController});
  final QuickPicks content;
  final ScrollController? scrollController;

  @override
  State<QuickPicksWidget> createState() => _QuickPicksWidgetState();
}

class _QuickPicksWidgetState extends State<QuickPicksWidget> {
  ScrollController? _ownController;

  ScrollController get _effectiveController =>
      widget.scrollController ?? (_ownController ??= ScrollController());

  @override
  void dispose() {
    _ownController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final PlayerController playerController = Get.find<PlayerController>();
    final isDesktopLayout = AppLayout.isExpanded(context);
    final controller = _effectiveController;

    return SizedBox(
      height: isDesktopLayout ? 350 : 340,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          DesktopSectionHeader(
            title: widget.content.title.t,
            scrollController: isDesktopLayout ? controller : null,
            padding: EdgeInsets.symmetric(horizontal: isDesktopLayout ? 16 : 0),
            scrollStep: 520,
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Scrollbar(
              thickness: GetPlatform.isDesktop ? null : 0,
              controller: controller,
              child: GridView.builder(
                  controller: controller,
                  padding: isDesktopLayout
                      ? const EdgeInsets.symmetric(horizontal: 16)
                      : EdgeInsets.zero,
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: widget.content.songList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: isDesktopLayout ? .24 / 1 : .26 / 1,
                    crossAxisSpacing: isDesktopLayout ? 8 : 1,
                    mainAxisSpacing: isDesktopLayout ? 10 : 5,
                  ),
                  itemBuilder: (_, item) {
                    final song = widget.content.songList[item];
                    return Listener(
                      onPointerDown: (PointerDownEvent event) {
                        if (event.buttons == kSecondaryMouseButton) {
                          //show songinfobotomsheet
                          showModalBottomSheet(
                            constraints: const BoxConstraints(maxWidth: 500),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(10.0)),
                            ),
                            isScrollControlled: true,
                            context: playerController
                                .homeScaffoldkey.currentState!.context,
                            builder: (context) => SongInfoBottomSheet(
                              song,
                            ),
                          ).whenComplete(
                              () => Get.delete<SongInfoController>());
                        }
                      },
                      child: Obx(() {
                        final isPlaying =
                            playerController.currentSong.value?.id ==
                                song.id;
                        final cs = Theme.of(context).colorScheme;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeInOut,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: isPlaying
                                ? cs.primaryContainer
                                : cs.surfaceContainerLow,
                          ),
                          child: Material(
                            type: MaterialType.transparency,
                            child: ListTile(
                                contentPadding: const EdgeInsets.only(left: 5),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                leading: SongStatusBadges(
                                  songId: song.id,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      boxShadow: isPlaying
                                          ? [
                                              BoxShadow(
                                                color: cs.primary
                                                    .withValues(alpha: 0.3),
                                                blurRadius: 8,
                                                offset: const Offset(0, 2),
                                              )
                                            ]
                                          : null,
                                    ),
                                    child: HoverCardWrapper(
                                      borderRadius: 8.0,
                                      onPlayTap: () {
                                        playerController.pushSongToQueue(
                                            song);
                                      },
                                      child: ImageWidget(
                                        song: song,
                                        size: 55,
                                      ),
                                    ),
                                  ),
                                ),
                                title: Text(
                                  song.title,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: isPlaying ? cs.primary : null,
                                        fontWeight: isPlaying
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                      ),
                                ),
                                subtitle: Text(
                                  () {
                                    final artist = song.artist?.trim();
                                    if (artist != null &&
                                        artist.isNotEmpty &&
                                        artist.toLowerCase() != 'null') {
                                      return artist;
                                    }
                                    final podcast = song.extras?['podcastTitle']
                                        ?.toString()
                                        .trim();
                                    if (podcast != null &&
                                        podcast.isNotEmpty &&
                                        podcast.toLowerCase() != 'null') {
                                      return podcast;
                                    }
                                    final date = song.extras?['publishDate']
                                        ?.toString()
                                        .trim();
                                    final len = song.extras?['length']
                                        ?.toString()
                                        .trim();
                                    final parts = [
                                      if (date != null && date.isNotEmpty) date,
                                      if (len != null && len.isNotEmpty) len,
                                    ];
                                    return parts.join(' • ');
                                  }(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.titleSmall,
                                ),
                                onTap: () {
                                  playerController
                                      .pushSongToQueue(song);
                                },
                                onLongPress: () {
                                  showModalBottomSheet(
                                    constraints:
                                        const BoxConstraints(maxWidth: 500),
                                    shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(10.0)),
                                    ),

                                    isScrollControlled: true,
                                    context: playerController
                                        .homeScaffoldkey.currentState!.context,
                                    //constraints: BoxConstraints(maxHeight:Get.height),

                                    builder: (context) => SongInfoBottomSheet(
                                        song),
                                  ).whenComplete(
                                      () => Get.delete<SongInfoController>());
                                },
                                trailing: (GetPlatform.isDesktop)
                                    ? IconButton(
                                        splashRadius: 20,
                                        onPressed: () {
                                          showModalBottomSheet(
                                            constraints: const BoxConstraints(
                                                maxWidth: 500),
                                            shape: const RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.vertical(
                                                      top: Radius.circular(
                                                          10.0)),
                                            ),

                                            isScrollControlled: true,
                                            context: playerController
                                                .homeScaffoldkey
                                                .currentState!
                                                .context,
                                            //constraints: BoxConstraints(maxHeight:Get.height),
                                            barrierColor: Colors.transparent
                                                .withAlpha(100),
                                            builder: (context) =>
                                                SongInfoBottomSheet(
                                                    song),
                                          ).whenComplete(() =>
                                              Get.delete<SongInfoController>());
                                        },
                                        icon: const Icon(Icons.more_vert))
                                    : null),
                          ),
                        );
                      }),
                    );
                  }),
            ),
          ),
          const SizedBox(height: 20)
        ],
      ),
    );
  }
}
