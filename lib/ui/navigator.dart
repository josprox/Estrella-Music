import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:estrella_music/models/album.dart';
import 'package:estrella_music/models/artist.dart';
import 'package:estrella_music/ui/utils/player_overlay_route_guard.dart';

import 'package:estrella_music/ui/screens/Artists/artist_screen.dart';
import 'package:estrella_music/ui/screens/Home/home_screen.dart';
import 'package:estrella_music/ui/screens/Home/home_screen_controller.dart';
import 'package:estrella_music/ui/player/player_controller.dart';

import 'screens/Album/album_screen.dart';
import 'screens/Playlist/playlist_screen.dart';
import 'screens/Artists/artist_content_list_screen.dart';
import 'screens/Search/search_result_screen.dart';
import 'screens/Search/search_screen.dart';

class ScreenNavigationSetup {
  ScreenNavigationSetup._();

  static const id = 1;
  static const homeScreen = '/homeScreen';
  static const searchScreen = '/searchScreen';
  static const searchResultScreen = '/searchResultScreen';
  static const artistScreen = '/artistScreen';
  static const artistContentListScreen = '/artistContentListScreen';
  static const albumScreen = '/albumScreen';
  static const playlistScreen = '/playlistScreen';
}

GetPageRoute<dynamic> _screenRoute({
  required Widget Function() page,
  required RouteSettings settings,
}) {
  return GetPageRoute<dynamic>(
    settings: settings,
    page: () => Builder(
      builder: (context) => ColoredBox(
        color: Theme.of(context).colorScheme.surface,
        child: page(),
      ),
    ),
  );
}

class _HistoryRouteEntry {
  _HistoryRouteEntry({
    required this.settings,
    this.pageBuilder,
  });

  final RouteSettings settings;
  final Widget Function()? pageBuilder;
}

/// Browser-like back/forward history manager for the nested desktop navigator.
class ScreenNavigationHistory {
  ScreenNavigationHistory._();

  static final List<_HistoryRouteEntry> _routeStack = [];
  static final List<_HistoryRouteEntry> _forwardStack = [];
  static bool _isReplayingForward = false;
  static bool _isClearingToRoot = false;

  static final canGoBack = false.obs;
  static final canGoForward = false.obs;

  static void _syncFlags() {
    void update() {
      canGoBack.value =
          Get.nestedKey(ScreenNavigationSetup.id)?.currentState?.canPop() ??
              false;
      canGoForward.value = _forwardStack.isNotEmpty;
    }

    final phase = SchedulerBinding.instance.schedulerPhase;
    if (phase == SchedulerPhase.persistentCallbacks ||
        phase == SchedulerPhase.transientCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) => update());
    } else {
      update();
    }
  }

  static void onPush(Route<dynamic> route) {
    _routeStack.add(_HistoryRouteEntry(
      settings: route.settings,
      pageBuilder: route is GetPageRoute ? route.page : null,
    ));
    if (!_isReplayingForward) {
      _forwardStack.clear();
    }
    _syncFlags();
  }

  static void onPop(Route<dynamic> route) {
    if (_routeStack.isNotEmpty) {
      final popped = _routeStack.removeLast();
      if (!_isClearingToRoot &&
          popped.settings.name != ScreenNavigationSetup.homeScreen) {
        _forwardStack.add(popped);
      }
    }
    _syncFlags();
  }

  static void onRemove(Route<dynamic> route) {
    _routeStack.removeWhere((e) => e.settings == route.settings);
    _syncFlags();
  }

  static void popToHomeRoot() {
    final nested = Get.nestedKey(ScreenNavigationSetup.id)?.currentState;
    _isClearingToRoot = true;
    try {
      _forwardStack.clear();
      nested?.popUntil((route) => route.isFirst);
    } finally {
      _isClearingToRoot = false;
      _syncFlags();
    }
  }

  static Future<void> goBack() async {
    // Always dismiss any open player overlay (queue drawer, Up-Next sheet, or
    // full-screen player) BEFORE popping the underlying screen route.
    if (Get.isRegistered<PlayerController>()) {
      final dismissed =
          await Get.find<PlayerController>().dismissPlayerOverlayIfOpen();
      if (dismissed) return;
    }

    final nested = Get.nestedKey(ScreenNavigationSetup.id)?.currentState;
    if (nested == null || !nested.canPop()) return;
    nested.pop();
    _syncFlags();
  }

  static Future<void> goForward() async {
    if (Get.isRegistered<PlayerController>()) {
      final dismissed =
          await Get.find<PlayerController>().dismissPlayerOverlayIfOpen();
      if (dismissed) return;
    }

    final nested = Get.nestedKey(ScreenNavigationSetup.id)?.currentState;
    if (nested == null || _forwardStack.isEmpty) return;
    final entry = _forwardStack.removeLast();
    _isReplayingForward = true;
    try {
      final name = entry.settings.name;
      if (name != null &&
          name.isNotEmpty &&
          name != ScreenNavigationSetup.homeScreen) {
        nested.pushNamed(name, arguments: entry.settings.arguments);
      } else if (entry.pageBuilder != null) {
        nested.push(GetPageRoute(
          page: entry.pageBuilder!,
          settings: entry.settings,
        ));
      }
    } finally {
      _isReplayingForward = false;
      _syncFlags();
    }
  }
}

class ScreenNavigationObserver extends NavigatorObserver {
  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    PlayerOverlayRouteGuard.detachFromRoute(route);
    super.didPop(route, previousRoute);
    ScreenNavigationHistory.onPop(route);
    _updateNavbar();
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    PlayerOverlayRouteGuard.attachToRoute(route);
    ScreenNavigationHistory.onPush(route);
    _updateNavbar();
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    PlayerOverlayRouteGuard.detachFromRoute(route);
    super.didRemove(route, previousRoute);
    ScreenNavigationHistory.onRemove(route);
    _updateNavbar();
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    PlayerOverlayRouteGuard.detachFromRoute(oldRoute);
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    PlayerOverlayRouteGuard.attachToRoute(newRoute);
    if (oldRoute != null) ScreenNavigationHistory.onRemove(oldRoute);
    if (newRoute != null) ScreenNavigationHistory.onPush(newRoute);
    _updateNavbar();
  }

  void _updateNavbar() {
    try {
      if (Get.isRegistered<HomeScreenController>()) {
        Get.find<HomeScreenController>().whenHomeScreenOnTop();
      }
    } catch (_) {}
  }
}

class ScreenNavigation extends StatelessWidget {
  const ScreenNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
        key: Get.nestedKey(ScreenNavigationSetup.id),
        initialRoute: '/homeScreen',
        observers: [ScreenNavigationObserver()],
        onGenerateRoute: (settings) {
          Get.routing.args = settings.arguments;
          switch (settings.name) {
            case ScreenNavigationSetup.homeScreen:
              return _screenRoute(
                  page: () => const HomeScreen(), settings: settings);

            case ScreenNavigationSetup.albumScreen:
              final id = (settings.arguments as (Album?, String)).$2;
              return _screenRoute(
                  page: () => AlbumScreen(
                        key: Key(id),
                      ),
                  settings: settings);

            case ScreenNavigationSetup.playlistScreen:
              final id = (settings.arguments as List)[1] as String;
              return _screenRoute(
                  page: () => PlaylistScreen(
                        key: Key(id),
                      ),
                  settings: settings);

            case ScreenNavigationSetup.searchScreen:
              return _screenRoute(
                  page: () => const SearchScreen(), settings: settings);

            case ScreenNavigationSetup.searchResultScreen:
              return _screenRoute(
                  page: () => const SearchResultScreen(), settings: settings);

            case ScreenNavigationSetup.artistScreen:
              final args = settings.arguments as List;
              final id = args[0] ? args[1] : (args[1] as Artist).browseId;
              return _screenRoute(
                  page: () => ArtistScreen(
                        key: Key(id),
                      ),
                  settings: settings);

            case ScreenNavigationSetup.artistContentListScreen:
              return _screenRoute(
                  page: () => const ArtistContentListScreen(),
                  settings: settings);

            default:
              return null;
          }
        });
  }
}
