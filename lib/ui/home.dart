import 'dart:io';
import 'package:audio_service/audio_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '/ui/screens/Home/home_screen_controller.dart';
import '/ui/screens/Settings/settings_screen_controller.dart';
import 'package:estrella_music/utils/helpers/helper.dart';
import 'package:estrella_music/ui/navigator.dart';
import 'package:estrella_music/ui/player/player.dart';
import 'player/components/mini_player.dart';
import 'player/player_controller.dart';
import 'widgets/bottom_nav_bar.dart';
import 'widgets/scroll_to_hide.dart';
import 'widgets/side_nav_bar.dart';
import 'widgets/sliding_up_panel.dart';
import 'widgets/snackbar.dart';
import 'widgets/up_next_queue.dart';
import 'package:estrella_music/generated/l10n.dart';
import 'package:estrella_music/ui/theme/app_layout.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  static const routeName = '/appHome';

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool _isHandlingBack = false;
  DateTime? _lastBackPressedAt;

  @override
  Widget build(BuildContext context) {
    printINFO("Home");
    final PlayerController playerController = Get.find<PlayerController>();
    final settingsScreenController = Get.find<SettingsScreenController>();
    final homeScreenController = Get.find<HomeScreenController>();
    final isWideScreen = !AppLayout.isCompact(context);
    if (!playerController.initFlagForPlayer) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        playerController.updateMinHeight();
      });
    }
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop || _isHandlingBack) return;
        _isHandlingBack = true;
        try {
          // 1-3. Close any open player overlay (drawer, Up-Next queue sheet,
          //      or full-screen player) from ANY screen before popping routes.
          if (await playerController.dismissPlayerOverlayIfOpen()) {
            return;
          }
          if (!context.mounted) return;

          // 4. Dismiss active keyboard focus if any text field is focused
          final primaryFocus = FocusManager.instance.primaryFocus;
          if (primaryFocus != null &&
              primaryFocus.hasFocus &&
              primaryFocus.context != null &&
              MediaQuery.viewInsetsOf(context).bottom > 0) {
            primaryFocus.unfocus();
            return;
          }

          // 5. Pop 1 step back in the nested navigator (Artist, Album, Playlist,
          //    SearchResult, Settings, Friends, etc.) — works uniformly for ALL screens.
          final nestedNavigator =
              Get.nestedKey(ScreenNavigationSetup.id)?.currentState;
          if (nestedNavigator != null && nestedNavigator.canPop()) {
            nestedNavigator.pop();
            return;
          }

          // 6. If on a secondary Home tab, return to the user's startup tab
          final startupTab = HomeScreenController.supportedStartupTabs
                  .contains(settingsScreenController.startupTabIndex.value)
              ? settingsScreenController.startupTabIndex.value
              : 0;
          if (homeScreenController.tabIndex.value != startupTab) {
            _selectStartupTab(
              homeScreenController,
              settingsScreenController,
              startupTab,
            );
            return;
          }

          // 7. Double-back confirmation on mobile to prevent accidental app exits
          if (!GetPlatform.isDesktop) {
            final now = DateTime.now();
            if (_lastBackPressedAt == null ||
                now.difference(_lastBackPressedAt!) >
                    const Duration(seconds: 2)) {
              _lastBackPressedAt = now;
              if (context.mounted) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    snackbar(
                      context,
                      'Presiona atrás de nuevo para salir',
                      size: SanckBarSize.MEDIUM,
                    ),
                  );
              }
              return;
            }
          }

          await Get.find<AudioHandler>().customAction("saveSession");
          if (GetPlatform.isDesktop) {
            exit(0);
          } else {
            await SystemNavigator.pop();
          }
        } finally {
          Future.delayed(const Duration(milliseconds: 220), () {
            _isHandlingBack = false;
          });
        }
      },
      child: Obx(
        () => Scaffold(
            bottomNavigationBar: (isWideScreen)
                ? null
                : ScrollToHideWidget(
                    isVisible: homeScreenController.isHomeSreenOnTop.isTrue &&
                        playerController.isPanelGTHOpened.isFalse,
                    child: const BottomNavBar()),
            key: playerController.homeScaffoldkey,
            endDrawer: GetPlatform.isDesktop || isWideScreen
                ? Container(
                    constraints: const BoxConstraints(maxWidth: 600),
                    decoration: BoxDecoration(
                      borderRadius:
                          const BorderRadius.only(topLeft: Radius.circular(10)),
                      border: Border(
                        left: BorderSide(
                            color: Theme.of(context).colorScheme.secondary),
                        top: BorderSide(
                            color: Theme.of(context).colorScheme.secondary),
                      ),
                    ),
                    margin: const EdgeInsets.only(
                      top: 5,
                      bottom: 106,
                    ),
                    child: SizedBox(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 60,
                            child: ColoredBox(
                              color: Theme.of(context).canvasColor,
                              child: Center(
                                  child: Padding(
                                padding: const EdgeInsets.only(
                                    left: 15.0, right: 15),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                        "${playerController.currentQueue.length} ${S.current.songs}"),
                                    Text(
                                      S.current.upNext,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge,
                                    ),
                                    Row(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            playerController
                                                .toggleQueueLoopMode();
                                          },
                                          child: Obx(
                                            () => Container(
                                              height: 30,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 20),
                                              decoration: BoxDecoration(
                                                color: playerController
                                                        .isQueueLoopModeEnabled
                                                        .isFalse
                                                    ? Colors.white24
                                                    : Colors.white
                                                        .withValues(alpha: 0.8),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Center(
                                                  child: Text(
                                                      S.current.queueLoop)),
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                            onPressed: () {
                                              if (playerController
                                                  .isShuffleModeEnabled
                                                  .isTrue) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(snackbar(
                                                        context,
                                                        S.current
                                                            .queueShufflingDeniedMsg,
                                                        size:
                                                            SanckBarSize.BIG));
                                                return;
                                              }
                                              playerController.shuffleQueue();
                                            },
                                            icon: const Icon(Icons.shuffle)),
                                        IconButton(
                                            onPressed: () {
                                              playerController.clearQueue();
                                            },
                                            icon: const Icon(
                                                Icons.playlist_remove)),
                                      ],
                                    )
                                  ],
                                ),
                              )),
                            ),
                          ),
                          const Expanded(
                            child: UpNextQueue(
                              isQueueInSlidePanel: false,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : null,
            drawerScrimColor: Colors.transparent,
            body: LayoutBuilder(
              builder: (context, constraints) => Obx(() {
                final cs = Theme.of(context).colorScheme;
                final showWideShell =
                    settingsScreenController.isBottomNavBarEnabled.isFalse &&
                        isWideScreen;

                Widget buildMainShell() {
                  final nav = showWideShell
                      ? Row(
                          children: [
                            const SideNavBar(),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(0, 4, 12, 4),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: cs.surfaceContainerLowest,
                                    borderRadius: BorderRadius.circular(22),
                                    border: Border.all(
                                      color: cs.outlineVariant
                                          .withValues(alpha: 0.28),
                                      width: 1,
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(22),
                                    child: const ScreenNavigation(),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      : const ScreenNavigation();

                  if (!isWideScreen) return nav;
                  return Column(
                    children: [
                      Expanded(child: nav),
                      if (playerController.isPlayerVisible.value)
                        const MiniPlayer(),
                    ],
                  );
                }

                return playerController.isPlayerVisible.value
                    ? SlidingUpPanel(
                        onPanelSlide: playerController.panellistener,
                        controller: playerController.playerPanelController,
                        minHeight: playerController.playerPanelMinHeight.value,
                        maxHeight: constraints.maxHeight,
                        isDraggable: !isWideScreen,
                        renderPanelSheet: false,
                        boxShadow: const [],
                        onSwipeUp: () {
                          playerController.queuePanelController.open();
                        },
                        panelBuilder: (sc, onReorderStart, onReorderEnd) {
                          // Keep the full player mounted while the panel is
                          // collapsed. Replacing it with an empty widget disposed
                          // the album background and made it load again every time
                          // the user reopened the player.
                          return Player(mainScrollController: sc);
                        },
                        body: buildMainShell(),
                        header: !isWideScreen ? const MiniPlayer() : null,
                      )
                    : buildMainShell();
              }),
            )),
      ),
    );
  }

  void _selectStartupTab(
    HomeScreenController homeScreenController,
    SettingsScreenController settingsScreenController,
    int startupTab,
  ) {
    settingsScreenController.isBottomNavBarEnabled.isTrue
        ? homeScreenController.onBottonBarTabSelected(startupTab)
        : homeScreenController.onSideBarTabSelected(startupTab);
  }
}
