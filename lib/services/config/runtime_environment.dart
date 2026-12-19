import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Loads the single runtime configuration source bundled with the app.
///
/// The repository-root `./.env` file is declared as a Flutter asset in
/// `pubspec.yaml`, so the same path is used on Android, iOS, Windows, macOS,
/// Linux and web. The file must exist before the Flutter build starts.
class RuntimeEnvironment {
  RuntimeEnvironment._();

  static const String assetPath = '.env';

  static Future<bool> load({bool logMissing = true}) async {
    if (dotenv.isInitialized) return dotenv.env.isNotEmpty;

    try {
      await dotenv.load(fileName: assetPath, isOptional: true);
      final configured = dotenv.env.isNotEmpty;
      if (!configured && logMissing) {
        debugPrint(
          '[Startup] ./.env is empty or was not bundled; '
          'continuing without remote services.',
        );
      }
      return configured;
    } catch (error, stackTrace) {
      // Keep dotenv safe to read even when the asset is unavailable or invalid.
      // This prevents configuration failures from aborting before runApp().
      dotenv.loadFromString(envString: '', isOptional: true);
      if (logMissing) {
        debugPrint(
          '[Startup] Could not load ./.env; '
          'continuing without remote services: $error',
        );
        if (kDebugMode) debugPrintStack(stackTrace: stackTrace);
      }
      return false;
    }
  }
}
