import 'dart:io';
import 'dart:ui' show PointerDeviceKind;
import 'package:estrella_music/services/sync/music_sqlite_service.dart';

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

class _CloudSync extends _LocalSync {
  _CloudSync(this.database);
  final MusicSqliteService database;

  @override
  bool get isCloudMode => true;

  @override
  Future<void> recordPlaylistTrackChange(String playlistId, String trackId,
      {required bool deleted,
      Map<String, dynamic> track = const {},
      int? position}) async {
    await database.recordLocalChange(
      accountKey: 'test',
      entityType: 'playlist_track',
      entityId: '$playlistId:$trackId',
      operation: 'upsert',
      parentId: playlistId,
      payload: {...track, 'position': position},
    );
  }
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
    Get.put<SyncService>(_LocalSync());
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

  testWidgets(
      'Windows mouse selects a cloud playlist after closing the song menu',
      (tester) async {
    final database = MusicSqliteService();
    await tester.runAsync(() async {
      await database.initialize(databasePath: ':memory:');
      await SqliteStore.initialize(directory.path);
      SqliteStore.boxBackendResolver = (_) => MusicStoreBackend.sqlite;
      final playlists = await SqliteStore.openBox('LibraryPlaylists');
      for (var i = 0; i < 4; i++) {
        await playlists.put('LIB$i', {
          'playlistId': 'LIB$i',
          'title': 'Mix $i',
          'isCloudPlaylist': true,
        });
      }
    });
    addTearDown(database.closeDatabase);
    Get.put<SyncService>(_CloudSync(database));
    const song = MediaItem(id: 'album-song', title: 'Mi gran amor');
    await tester.binding.setSurfaceSize(const Size(1400, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData.dark(),
      home: Scaffold(body: Builder(builder: (context) {
        return TextButton(
          onPressed: () => showModalBottomSheet<void>(
            context: context,
            builder: (sheet) => ListTile(
              title: const Text('Add'),
              onTap: () => AddToPlaylist.fromSongMenu(sheet, song),
            ),
          ),
          child: const Text('Menu'),
        );
      })),
    ));
    for (final target in ['Menu', 'Add']) {
      await tester.tap(find.text(target), kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
    }
    final row = find.byKey(const ValueKey('LIB2'));
    expect(row.hitTestable(), findsOneWidget);
    await tester.tapAt(tester.getCenter(row) + const Offset(100, 0),
        kind: PointerDeviceKind.mouse);
    await tester.pumpAndSettle();
    expect(find.byType(AddToPlaylist), findsNothing);
    expect(SqliteStore.box('LIB2').values.single['videoId'], song.id);
    expect(database.pendingChanges('test').single.entityId, 'LIB2:album-song');
  }, variant: const TargetPlatformVariant({TargetPlatform.windows}));
}
