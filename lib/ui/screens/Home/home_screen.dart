import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '/ui/screens/Search/search_screen_controller.dart';
import 'package:estrella_music/ui/screens/Search/search_screen.dart';
import 'package:estrella_music/ui/widgets/home_profile_card.dart';
import '/ui/widgets/animated_screen_transition.dart';

import 'package:estrella_music/ui/screens/Library/library.dart';

import 'package:estrella_music/ui/screens/Settings/settings_screen_controller.dart';
import 'package:estrella_music/ui/player/player_controller.dart';
import '/ui/widgets/create_playlist_dialog.dart';
import 'package:estrella_music/ui/navigator.dart';
import 'package:estrella_music/ui/widgets/content_list_widget.dart';
import 'package:estrella_music/ui/widgets/shimmer_widgets/home_shimmer.dart';
import 'home_screen_controller.dart';
import 'package:estrella_music/ui/screens/Settings/settings_screen.dart';
import 'package:estrella_music/ui/screens/Friends/friends_management_screen.dart';
import '/models/quick_picks.dart';

import '/ui/theme/app_spacing.dart';
import 'package:estrella_music/ui/theme/app_layout.dart';
import 'package:estrella_music/ui/widgets/home_custom_sections.dart';
import 'package:estrella_music/ui/widgets/suggested_playlist_carousel.dart';
import 'package:estrella_music/services/stats/wrapped_stats_service.dart';
import 'package:estrella_music/ui/screens/Wrapped/wrapped_screen.dart';
import 'package:estrella_music/generated/l10n.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PlayerController playerController = Get.find<PlayerController>();
    final HomeScreenController homeScreenController =
        Get.find<HomeScreenController>();
    final SettingsScreenController settingsScreenController =
        Get.find<SettingsScreenController>();

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Obx(
        () => ((homeScreenController.tabIndex.value == 0 &&
                        !GetPlatform.isDesktop) ||
                    homeScreenController.tabIndex.value == 1) &&
                settingsScreenController.isBottomNavBarEnabled.isFalse
            ? Obx(
                () => Padding(
                  padding: EdgeInsets.only(
                    bottom: playerController.playerPanelMinHeight.value >
                            Get.mediaQuery.padding.bottom
                        ? playerController.playerPanelMinHeight.value -
                            Get.mediaQuery.padding.bottom
                        : playerController.playerPanelMinHeight.value,
                  ),
                  child: FloatingActionButton(
                    onPressed: () {
                      if (homeScreenController.tabIndex.value == 1) {
                        showDialog(
                            context: context,
                            builder: (_) => const CreateNRenamePlaylistPopup());
                      } else {
                        Get.toNamed(ScreenNavigationSetup.searchScreen,
                            id: ScreenNavigationSetup.id);
                      }
                    },
                    child: Icon(
                      homeScreenController.tabIndex.value == 1
                          ? Icons.add_rounded
                          : Icons.search_rounded,
                    ),
                  ),
                ),
              )
            : const SizedBox.shrink(),
      ),
      body: Obx(
        () => AnimatedScreenTransition(
          enabled: settingsScreenController
              .isTransitionAnimationDisabled.isFalse,
          resverse: homeScreenController.reverseAnimationtransiton,
          horizontalTransition:
              settingsScreenController.isBottomNavBarEnabled.isTrue,
          child: Center(
            key: ValueKey<int>(homeScreenController.tabIndex.value),
            child: const Body(),
          ),
        ),
      ),
    );
  }
}

// _GlassFab removed â€” replaced by standard FloatingActionButton above

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    final homeScreenController = Get.find<HomeScreenController>();
    final settingsScreenController = Get.find<SettingsScreenController>();

    final isDesktopLayout = AppLayout.isExpanded(context);
    final leftPadding = isDesktopLayout
        ? (settingsScreenController.isBottomNavBarEnabled.isTrue ? 20.0 : 16.0)
        : 0.0;

    if (homeScreenController.tabIndex.value == 0) {
      return Padding(
        padding: EdgeInsets.only(left: leftPadding),
        child: Stack(
          children: [
            GestureDetector(
              onTap: () {
                if (GetPlatform.isDesktop) {
                  final sscontroller = Get.find<SearchScreenController>();
                  if (sscontroller.focusNode.hasFocus) {
                    sscontroller.focusNode.unfocus();
                  }
                }
              },
              child: Obx(
                () => homeScreenController.networkError.isTrue
                    ? _NetworkError(
                        onRetry: () => homeScreenController.loadContent(forceRefresh: true))
                    : Obx(() {
                        homeScreenController.disposeDetachedScrollControllers();

                        final items = homeScreenController
                                .isContentFetched.value
                            ? [
                                if (isDesktopLayout)
                                  _DesktopHeroSection(
                                    homeScreenController: homeScreenController,
                                  )
                                else ...[
                                  const _MobileHeroCarousel(),
                                  Obx(() => SuggestedPlaylistCarousel(
                                      content:
                                          homeScreenController.quickPicks.value)),
                                  Obx(() => homeScreenController
                                          .mostListened.isEmpty
                                      ? const SizedBox.shrink()
                                      : MostListenedWidget(
                                          content: homeScreenController
                                              .mostListened)),
                                ],
                                if (isDesktopLayout)
                                  Obx(() => SuggestedPlaylistCarousel(
                                      content: homeScreenController
                                          .quickPicks.value)),
                                Obx(() =>
                                    homeScreenController.randomMusic.value !=
                                            null
                                        ? SuggestedPlaylistCarousel(
                                            content: homeScreenController
                                                .randomMusic.value!)
                                        : const SizedBox.shrink()),
                                Obx(() => homeScreenController
                                            .forgottenFavorites.value !=
                                        null
                                    ? SuggestedPlaylistCarousel(
                                        content: homeScreenController
                                            .forgottenFavorites.value!)
                                    : const SizedBox.shrink()),
                                // ?? Daily Discover (Metrolist parity) ??
                                Obx(() =>
                                    homeScreenController.dailyDiscover.value !=
                                            null
                                        ? SuggestedPlaylistCarousel(
                                            content: homeScreenController
                                                .dailyDiscover.value!)
                                        : const SizedBox.shrink()),
                                // ?? Keep Listening ??
                                Obx(() =>
                                    homeScreenController.keepListening.value !=
                                            null
                                        ? SuggestedPlaylistCarousel(
                                            content: homeScreenController
                                                .keepListening.value!)
                                        : const SizedBox.shrink()),
                                // ?? Similar Recommendations ??
                                Obx(() => homeScreenController
                                            .similarRecommendations.value !=
                                        null
                                    ? SuggestedPlaylistCarousel(
                                        content: homeScreenController
                                            .similarRecommendations.value!)
                                    : const SizedBox.shrink()),
                                // ?? Community Playlists ??
                                Obx(() => homeScreenController
                                            .communityPlaylists.value !=
                                        null
                                    ? SuggestedPlaylistCarousel(
                                        content: homeScreenController
                                            .communityPlaylists.value!)
                                    : const SizedBox.shrink()),
                                ...getWidgetList(
                                    homeScreenController.middleContent,
                                    homeScreenController),
                                ...getWidgetList(
                                    homeScreenController.fixedContent,
                                    homeScreenController),
                              ]
                            : [const HomeShimmer()];

                        return RefreshIndicator(
                          onRefresh: homeScreenController.refreshContent,
                          child: CustomScrollView(
                            physics: const AlwaysScrollableScrollPhysics(
                              parent: BouncingScrollPhysics(),
                            ),
                            slivers: [
                              if (isDesktopLayout)
                                SliverToBoxAdapter(
                                  child: _DesktopHomeHeader(
                                    onRefresh:
                                        homeScreenController.refreshContent,
                                  ),
                                )
                              else
                                SliverAppBar(
                                  floating: true,
                                  surfaceTintColor:
                                      Theme.of(context).colorScheme.surface,
                                  backgroundColor:
                                      Theme.of(context).colorScheme.surface,
                                  title: Text(
                                    S.current.home,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                          fontSize: 30,
                                          fontWeight: FontWeight.bold,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface,
                                        ),
                                  ),
                                  actions: [
                                    IconButton(
                                      icon: const Icon(
                                          Icons.group_add_rounded,
                                          size: 26),
                                      tooltip: S.current.friends,
                                      onPressed: () {
                                        Get.to(
                                          () =>
                                              const FriendsManagementScreen(),
                                          id: ScreenNavigationSetup.id,
                                          transition: Transition.rightToLeft,
                                        );
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                          Icons.settings_outlined,
                                          size: 26),
                                      tooltip: S.current.settings,
                                      onPressed: () {
                                        Get.to(
                                          () => const SettingsScreen(
                                              isBottomNavActive: false),
                                          id: ScreenNavigationSetup.id,
                                          transition: Transition.rightToLeft,
                                        );
                                      },
                                    ),
                                    const SizedBox(width: 4),
                                  ],
                                ),
                              SliverPadding(
                                padding: EdgeInsets.only(
                                  left: isDesktopLayout ? 8 : 0,
                                  right: isDesktopLayout ? 16 : 0,
                                  bottom: isDesktopLayout ? 36 : 200,
                                  top: isDesktopLayout ? 8 : 15,
                                ),
                                sliver: SliverList(
                                  delegate: SliverChildBuilderDelegate(
                                    (_, i) => items[i],
                                    childCount: items.length,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
              ),
            ),
          ],
        ),
      );
    } else if (homeScreenController.tabIndex.value == 1) {
      return settingsScreenController.isBottomNavBarEnabled.isTrue
          ? const SongsLibraryWidget(isBottomNavActive: true)
          : const SongsLibraryWidget();
    } else if (homeScreenController.tabIndex.value == 2) {
      return const SearchScreen();
    } else if (homeScreenController.tabIndex.value == 3) {
      return settingsScreenController.isBottomNavBarEnabled.isTrue
          ? const PlaylistNAlbumLibraryWidget(
              isAlbumContent: true, isBottomNavActive: true)
          : const PlaylistNAlbumLibraryWidget(isAlbumContent: true);
    } else if (homeScreenController.tabIndex.value == 4) {
      return settingsScreenController.isBottomNavBarEnabled.isTrue
          ? const LibraryArtistWidget(isBottomNavActive: true)
          : const LibraryArtistWidget();
    } else if (homeScreenController.tabIndex.value == 5) {
      return settingsScreenController.isBottomNavBarEnabled.isTrue
          ? const PlaylistNAlbumLibraryWidget(
              isAlbumContent: false, isBottomNavActive: true)
          : const PlaylistNAlbumLibraryWidget(isAlbumContent: false);
    } else {
      return Center(child: Text('${homeScreenController.tabIndex.value}'));
    }
  }

  List<Widget> getWidgetList(
      dynamic list, HomeScreenController homeScreenController) {
    return list
        .map((content) {
          if (content.runtimeType == QuickPicks) {
            return SuggestedPlaylistCarousel(content: content);
          }
          final sc = ScrollController();
          homeScreenController.contentScrollControllers.add(sc);
          return ContentListWidget(content: content, scrollController: sc);
        })
        .whereType<Widget>()
        .toList();
  }
}

class _NetworkError extends StatelessWidget {
  final VoidCallback onRetry;
  const _NetworkError({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(S.current.home, style: tt.headlineSmall),
          ),
          Expanded(
            child: Center(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.wifi_off_rounded,
                        size: 64, color: cs.onSurface.withValues(alpha: 0.3)),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      S.current.networkError1,
                      textAlign: TextAlign.center,
                      style: tt.titleMedium?.copyWith(
                          color: cs.onSurface.withValues(alpha: 0.6)),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    FilledButton.icon(
                      onPressed: onRetry,
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: Text(S.current.retry),
                    )
                  ]),
            ),
          )
        ]),
      ),
    );
  }
}

class _DesktopHomeHeader extends StatelessWidget {
  const _DesktopHomeHeader({required this.onRefresh});

  final Future<void> Function() onRefresh;

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) return 'Buenos días';
    if (hour >= 12 && hour < 19) return 'Buenas tardes';
    return 'Buenas noches';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 32, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _greeting(),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.6,
                    color: cs.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Descubre música, tus perfiles y recomendaciones',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          FilledButton.tonalIcon(
            onPressed: onRefresh,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Actualizar'),
          ),
        ],
      ),
    );
  }
}

class _MobileHeroCarousel extends StatefulWidget {
  const _MobileHeroCarousel();

  @override
  State<_MobileHeroCarousel> createState() => _MobileHeroCarouselState();
}

class _MobileHeroCarouselState extends State<_MobileHeroCarousel> {
  final PageController _pageController = PageController(viewportFraction: 0.93);
  int _page = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isWrapped = WrappedStatsService.isWrappedSeason();
    if (!isWrapped) {
      return const HomeProfileCard();
    }

    final cs = Theme.of(context).colorScheme;
    final cards = <Widget>[
      const Padding(
        padding: EdgeInsets.only(right: 8),
        child: HomeProfileCard(margin: EdgeInsets.zero),
      ),
      const Padding(
        padding: EdgeInsets.only(left: 4),
        child: _DecemberWrappedBanner(margin: EdgeInsets.zero),
      ),
    ];

    return Column(
      children: [
        SizedBox(
          height: 174,
          child: PageView.builder(
            controller: _pageController,
            itemCount: cards.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (_, i) => cards[i],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(cards.length, (i) {
            final active = i == _page;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: active ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: active
                    ? cs.primary
                    : cs.onSurfaceVariant.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(999),
              ),
            );
          }),
        ),
        const SizedBox(height: 6),
      ],
    );
  }
}

class _DesktopHeroSection extends StatelessWidget {
  const _DesktopHeroSection({required this.homeScreenController});

  final HomeScreenController homeScreenController;

  @override
  Widget build(BuildContext context) {
    final isWrapped = WrappedStatsService.isWrappedSeason();
    return Obx(() {
      final hasMostListened = homeScreenController.mostListened.isNotEmpty;
      final cards = <Widget>[
        const HomeProfileCard(margin: EdgeInsets.zero),
        if (isWrapped) const _DecemberWrappedBanner(margin: EdgeInsets.zero),
        if (hasMostListened)
          MostListenedWidget(
            content: homeScreenController.mostListened,
            compactDesktopHero: true,
          ),
      ];

      if (cards.length == 1) {
        return const HomeProfileCard();
      }

      if (cards.length == 2) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 6, child: cards[0]),
                const SizedBox(width: 16),
                Expanded(flex: 5, child: cards[1]),
              ],
            ),
          ),
        );
      }

      return SizedBox(
        height: 172,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          physics: const BouncingScrollPhysics(),
          itemCount: cards.length,
          separatorBuilder: (_, __) => const SizedBox(width: 16),
          itemBuilder: (_, i) => SizedBox(
            width: i == 0 ? 480 : 420,
            child: cards[i],
          ),
        ),
      );
    });
  }
}

class _DecemberWrappedBanner extends StatelessWidget {
  const _DecemberWrappedBanner({this.margin});

  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;
    return Padding(
      padding: margin ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Get.to(
              () => const WrappedScreen(),
              transition: Transition.fadeIn,
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF5D3D24), Color(0xFF312014)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFF6B28B).withValues(alpha: 0.45),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF4F3724).withValues(alpha: 0.3),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6B28B),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    color: Color(0xFF23140A),
                    size: 26,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tu Wrapped $year está listo',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFFF5DDD0),
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Revive tus canciones, artistas y momentos del año',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color:
                              const Color(0xFFF5DDD0).withValues(alpha: 0.78),
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                if (MediaQuery.sizeOf(context).width >= 380)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFC9CD8D),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'Ver Wrapped',
                      style: TextStyle(
                        color: Color(0xFF23140A),
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  )
                else
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: Color(0xFFC9CD8D),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: 18,
                      color: Color(0xFF23140A),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
