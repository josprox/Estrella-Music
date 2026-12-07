import 'package:flutter/widgets.dart';

/// Shared responsive rules for the application shell.
///
/// Keeping the navigation threshold in one place prevents a resized desktop
/// window from showing both the side rail and the phone navigation bar.
abstract final class AppLayout {
  static const double compactBreakpoint = 840;

  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < compactBreakpoint;

  static bool isExpanded(BuildContext context) => !isCompact(context);
}
