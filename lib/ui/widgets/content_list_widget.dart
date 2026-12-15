import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import 'package:estrella_music/ui/screens/Search/search_result_screen_controller.dart';
import 'package:estrella_music/models/artist.dart';
import 'package:estrella_music/ui/navigator.dart';
import '/ui/widgets/content_list_widget_item.dart';
import 'image_widget.dart';
import 'hover_card_wrapper.dart';
import '/ui/theme/app_spacing.dart';
import 'package:estrella_music/ui/theme/app_layout.dart';
import 'desktop_section_header.dart';
import 'package:estrella_music/generated/l10n.dart';

class ContentListWidget extends StatefulWidget {
  /// ContentListWidget renders a horizontal-scroll section of Albums or Playlists
  const ContentListWidget(
      {super.key,
      this.content,
      this.isHomeContent = true,
      this.scrollController});

  final dynamic content;
  final bool isHomeContent;
  final ScrollController? scrollController;

  @override
  State<ContentListWidget> createState() => _ContentListWidgetState();
}

class _ContentListWidgetState extends State<ContentListWidget> {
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
    final content = widget.content;
    final isHomeContent = widget.isHomeContent;
    final isAlbumContent = content.runtimeType.toString() == 'AlbumContent';
    final isArtistContent = content.runtimeType.toString() == 'ArtistContent';
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final isDesktopLayout = AppLayout.isExpanded(context);
    final controller = _effectiveController;

    final cardWidth = isDesktopLayout ? 164.0 : 130.0;
    final cardHeight = isDesktopLayout ? 232.0 : 194.0;
    final imageSize = isDesktopLayout ? 152.0 : 120.0;
    final listHeight = isDesktopLayout ? 248.0 : 212.0;

    final sectionTitle = !isHomeContent && content.title.length > 14
        ? '${content.title.substring(0, 14)}…'
        : content.title;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Section header ──────────────────────────────────────────────────
          DesktopSectionHeader(
            title: sectionTitle,
            scrollController: isDesktopLayout ? controller : null,
            padding: EdgeInsets.only(
              left: isDesktopLayout ? 16 : AppSpacing.sm,
              right: isDesktopLayout ? 16 : AppSpacing.sm,
              bottom: AppSpacing.md,
            ),
            trailing: !isHomeContent
                ? TextButton(
                    onPressed: () {
                      final ctrl = Get.find<SearchResultScreenController>();
                      ctrl.applyFilter(content.title);
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md, vertical: AppSpacing.xs),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusPill),
                        side: BorderSide(
                          color: cs.primary.withValues(alpha: 0.4),
                          width: 1,
                        ),
                      ),
                    ),
                    child: Text(
                      S.current.viewAll,
                      style: tt.labelMedium?.copyWith(
                        color: cs.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  )
                : null,
          ),

          // ── Horizontal list ─────────────────────────────────────────────────
          SizedBox(
            height: listHeight,
            child: Scrollbar(
              thickness: GetPlatform.isDesktop ? null : 0,
              controller: controller,
              child: ListView.separated(
                controller: controller,
                addAutomaticKeepAlives: false,
                addRepaintBoundaries: false,
                physics: const BouncingScrollPhysics(),
                separatorBuilder: (_, __) =>
                    SizedBox(width: isDesktopLayout ? 16 : AppSpacing.md),
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(
                    horizontal: isDesktopLayout ? 16 : AppSpacing.sm),
                itemCount: isAlbumContent
                    ? content.albumList.length
                    : isArtistContent
                        ? content.content.length
                        : content.playlistList.length,
                itemBuilder: (_, index) {
                  if (isArtistContent) {
                    return _ArtistListItem(
                      content: content.content[index],
                      width: cardWidth,
                      height: cardHeight,
                      imageSize: imageSize,
                    );
                  }
                  return isAlbumContent
                      ? ContentListItem(
                          content: content.albumList[index],
                          width: cardWidth,
                          height: cardHeight,
                          imageSize: imageSize,
                        )
                      : ContentListItem(
                          content: content.playlistList[index],
                          width: cardWidth,
                          height: cardHeight,
                          imageSize: imageSize,
                        );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ArtistListItem extends StatelessWidget {
  const _ArtistListItem({
    required this.content,
    this.width = 130.0,
    this.height = 194.0,
    this.imageSize = 120.0,
  });

  final Artist content;
  final double width;
  final double height;
  final double imageSize;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        Get.toNamed(ScreenNavigationSetup.artistScreen,
            id: ScreenNavigationSetup.id, arguments: [false, content]);
      },
      child: SizedBox(
        width: width,
        height: height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            HoverCardWrapper(
              isCircle: true,
              child: ImageWidget(size: imageSize, artist: content),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              content.name,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if ((content.subscribers ?? '').isNotEmpty)
              Text(
                content.subscribers!,
                maxLines: 1,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall,
              ),
          ],
        ),
      ),
    );
  }
}
