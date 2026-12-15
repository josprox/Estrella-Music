import 'dart:io';

import 'package:file_picker/file_picker.dart';

/// Returns a filesystem path for consumers that use dart:io.
Future<String?> pickLocalDirectoryPath({String? dialogTitle}) async {
  if (Platform.isAndroid) {
    // Android's pickDirectory returns a SAF tree URI. Keep the plugin's
    // native path resolution until these consumers support content URIs.
    // ignore: deprecated_member_use
    return FilePicker.getDirectoryPath(dialogTitle: dialogTitle);
  }

  final directory = await FilePicker.pickDirectory(dialogTitle: dialogTitle);
  return directory?.toFilePath();
}
