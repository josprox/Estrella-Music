import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Synchronizes whether routes inside the nested navigator are allowed to
/// handle system/edge back gestures (Android Material 3 Predictive Back and
/// iOS Cupertino swipe-back).
///
/// While any player overlay (full-screen player or Up-Next queue) is open,
/// [canPopNestedRoutes] becomes `false`, setting `route.popGestureEnabled` to
/// `false` on every nested route so a back swipe closes the player first
/// instead of popping the screen behind the player.
class PlayerOverlayRouteGuard {
  PlayerOverlayRouteGuard._();

  static final ValueNotifier<bool> canPopNestedRoutes =
      ValueNotifier<bool>(true);

  static VoidCallback? onBlockedPopAttempt;

  static final Expando<PopEntry<Object?>> _routePopEntries =
      Expando<PopEntry<Object?>>('nestedPlayerOverlayPopEntry');

  static void setOverlayOpen(bool isOpen) {
    final canPop = !isOpen;
    if (canPopNestedRoutes.value != canPop) {
      canPopNestedRoutes.value = canPop;
    }
  }

  static void attachToRoute(Route<dynamic>? route) {
    if (route is ModalRoute && _routePopEntries[route] == null) {
      final entry = _NestedRoutePlayerPopEntry();
      _routePopEntries[route] = entry;
      route.registerPopEntry(entry);
    }
  }

  static void detachFromRoute(Route<dynamic>? route) {
    if (route is ModalRoute) {
      final entry = _routePopEntries[route];
      if (entry != null) {
        _routePopEntries[route] = null;
        route.unregisterPopEntry(entry);
      }
    }
  }
}

class _NestedRoutePlayerPopEntry extends PopEntry<Object?> {
  @override
  ValueListenable<bool> get canPopNotifier =>
      PlayerOverlayRouteGuard.canPopNestedRoutes;

  @override
  void onPopInvokedWithResult(bool didPop, Object? result) {
    if (didPop) return;
    PlayerOverlayRouteGuard.onBlockedPopAttempt?.call();
  }
}
