import 'dart:io';

import 'package:audio_service/audio_service.dart';
import 'package:estrella_music/generated/l10n.dart';
import 'package:estrella_music/models/media_item_builder.dart';
import 'package:estrella_music/services/storage/sqlite_store.dart';
import 'package:estrella_music/services/sync/sync_service.dart';
import 'package:estrella_music/ui/widgets/add_to_playlist.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:material_ui/material_ui.dart';

class _LocalSync extends SyncService {
  @override
  // Skip network and account listeners in the local storage test.
  // ignore: must_call_super
  void onInit() {}

  @override
  void onClose() {}

  @override
  bool get isCloudMode => false;
}

void main() {
  late Directory directory;
  setUp(() async {
    await S.load(const Locale('es'));
    directory = await Directory.systemTemp.createTemp('playlist-test-');
    Hive.init(directory.path);
    SqliteStore.boxBackendResolver = (_) => MusicStoreBackend.hive;
    final playlists = await SqliteStore.openBox('LibraryPlaylists');
    await playlists
        .put('LIB123', {'playlistId': 'LIB123', 'title': 'Mi lista'});
    await SqliteStore.openBox('LIB123');
    Get.put<SyncService>(_LocalSync());
  });

  tearDown(() async {
    Get.reset();
    await SqliteStore.close();
    SqliteStore.boxBackendResolver = null;
    await directory.delete(recursive: true);
  });

  testWidgets(
      'tocar una playlist guarda canciones sin extras y evita duplicados',
      (tester) async {
    const song = MediaItem(id: 'track', title: 'Canción', artist: 'Yuri');
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: Builder(builder: (context) {
        return TextButton(
          onPressed: () => showDialog<void>(
            context: context,
            builder: (_) => const AddToPlaylist([song, song]),
          ),
          child: const Text('Abrir'),
        );
      })),
    ));
    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      await tester.tap(find.text('Mi lista'));
      await SqliteStore.openBox('LIB123');
      await Hive.box('LIB123').flush();
    });
    await tester.pumpAndSettle();
    expect(find.byType(AddToPlaylist), findsNothing);
    final tracks = SqliteStore.box('LIB123');
    expect(tracks.length, 1);
    final saved = MediaItemBuilder.fromJson(tracks.values.single);
    expect(saved.id, song.id);
    expect(saved.artist, song.artist);
  });
}
