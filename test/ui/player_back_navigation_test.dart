import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'package:estrella_music/ui/utils/player_overlay_route_guard.dart';
import 'package:estrella_music/ui/widgets/sliding_up_panel.dart';

class _TestNestedObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    PlayerOverlayRouteGuard.attachToRoute(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    PlayerOverlayRouteGuard.detachFromRoute(route);
    super.didPop(route, previousRoute);
  }
}

Future<void> _sendAndroidEdgeSwipeBack(WidgetTester tester) async {
  const codec = StandardMethodCodec();
  final messenger = tester.binding.defaultBinaryMessenger;

  await messenger.handlePlatformMessage(
    'flutter/backgesture',
    codec.encodeMethodCall(
      const MethodCall('startBackGesture', <String, Object?>{
        'touchOffset': <double>[10.0, 300.0],
        'progress': 0.0,
        'swipeEdge': 0,
      }),
    ),
    (_) {},
  );
  await tester.pump();

  await messenger.handlePlatformMessage(
    'flutter/backgesture',
    codec.encodeMethodCall(
      const MethodCall('updateBackGestureProgress', <String, Object?>{
        'touchOffset': <double>[180.0, 300.0],
        'progress': 0.65,
        'swipeEdge': 0,
      }),
    ),
    (_) {},
  );
  await tester.pump();

  messenger.handlePlatformMessage(
    'flutter/backgesture',
    codec.encodeMethodCall(const MethodCall('commitBackGesture')),
    (_) {},
  );
  await tester.pumpAndSettle();
}

void main() {
  tearDown(() {
    PlayerOverlayRouteGuard.setOverlayOpen(false);
    PlayerOverlayRouteGuard.onBlockedPopAttempt = null;
  });

  testWidgets(
    'Android edge-swipe back (flutter/backgesture) closes open player BEFORE popping Album/Artist route',
    (WidgetTester tester) async {

      final nestedKey = GlobalKey<NavigatorState>();
      final panelController = PanelController();
      var panelPosition = 0.0;

      PlayerOverlayRouteGuard.onBlockedPopAttempt = () {
        if (panelController.isAttached) {
          panelController.close();
        }
      };

      await tester.pumpWidget(
        GetMaterialApp(
          home: PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) async {
              if (didPop) return;
              if (panelController.isAttached &&
                  (panelController.isPanelOpen ||
                      panelController.panelPosition > 0.05 ||
                      panelPosition > 0.05)) {
                await panelController.close();
                return;
              }
              final nested = nestedKey.currentState;
              if (nested != null && nested.canPop()) {
                nested.pop();
              }
            },
            child: Scaffold(
              body: SlidingUpPanel(
                controller: panelController,
                minHeight: 64,
                maxHeight: 600,
                onPanelSlide: (pos) {
                  panelPosition = pos;
                  PlayerOverlayRouteGuard.setOverlayOpen(pos > 0.05);
                },
                panel: const Center(child: Text('Full Player')),
                body: Navigator(
                  key: nestedKey,
                  initialRoute: '/home',
                  observers: [_TestNestedObserver()],
                  onGenerateRoute: (settings) {
                    if (settings.name == '/album') {
                      return GetPageRoute<void>(
                        settings: settings,
                        page: () => const Center(child: Text('Album Page')),
                      );
                    }
                    if (settings.name == '/home') {
                      return GetPageRoute<void>(
                        settings: settings,
                        page: () => const Center(child: Text('Home Page')),
                      );
                    }
                    return null;
                  },
                ),
              ),
            ),
          ),
        ),
      );

      // 1. Open Album screen inside nested navigator.
      nestedKey.currentState!.pushNamed('/album');
      await tester.pumpAndSettle();
      expect(nestedKey.currentState!.canPop(), isTrue);
      expect(find.text('Album Page'), findsOneWidget);

      // 2. Open Full Player panel over Album screen.
      panelController.open();
      await tester.pumpAndSettle();
      expect(panelController.isPanelOpen, isTrue);
      expect(PlayerOverlayRouteGuard.canPopNestedRoutes.value, isFalse);

      // 3. First Android edge-swipe back: MUST close Player, keeping Album open!
      await _sendAndroidEdgeSwipeBack(tester);

      expect(panelController.isPanelClosed, isTrue);
      expect(PlayerOverlayRouteGuard.canPopNestedRoutes.value, isTrue);
      expect(nestedKey.currentState!.canPop(), isTrue);
      expect(find.text('Album Page'), findsOneWidget);

      // 4. Second Android edge-swipe back: NOW pops Album back to Home!
      await _sendAndroidEdgeSwipeBack(tester);

      expect(nestedKey.currentState!.canPop(), isFalse);
      expect(find.text('Home Page'), findsOneWidget);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.android),
  );
}
