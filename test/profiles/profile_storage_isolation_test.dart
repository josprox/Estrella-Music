import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:estrella_music/music_provider/library_pages.dart';
import 'package:estrella_music/services/sync/repository/sync_local_repository.dart';
import 'package:estrella_music/music_provider/providers/local_song_metadata_store.dart';
import 'package:estrella_music/profiles/profile_storage_namespace.dart';
import 'package:estrella_music/services/storage/sqlite_store.dart';

void main() {
  late Directory directory;

  setUp(() async {
    directory =
        await Directory.systemTemp.createTemp('estrella-profile-store-');
    await SqliteStore.initialize(directory.path, migrateLegacyHive: false);
    SqliteStore.boxNameResolver = ProfileStorageNamespace.resolve;
    SqliteStore.boxBackendResolver = ProfileStorageNamespace.backendFor;
  });

  tearDown(() async {
    await SqliteStore.close();
    SqliteStore.boxNameResolver = null;
    SqliteStore.boxBackendResolver = null;
    if (await directory.exists()) await directory.delete(recursive: true);
  });

  test('paged eMusic bootstrap survives closing and reopening SQLite', () async {
    Future<void> openProfile() => ProfileStorageNamespace.activateAndOpen(
          profileId: 'fresh',
          providerId: 'joss.streaming',
        );

    await openProfile();
    final snapshot = await readLibraryPages((query) async {
      final kind = query['collection'] as String;
      final offset = query['offset'] as int;
      return {
        'data': {
          'version': 12,
          'hasMore': offset == 0,
          'nextOffset': offset + 1,
          kind: [
            if (kind == 'playlists')
              {
                'playlistId': 'list$offset',
                'title': 'List $offset',
                'tracks': [
                  {'videoId': 'song$offset'}
                ],
              }
            else
              {'videoId': 'song$offset', 'browseId': 'album$offset'},
          ],
        }
      };
    });
    final repo = SyncLocalRepository();
    await repo.mergePlaylists(snapshot['playlists']);
    await repo.replaceBoxValues('LIBFAV', snapshot['favorites']);
    await repo.replaceBoxValues('LibraryAlbums', snapshot['albums'],
        idKeys: ['browseId']);
    await SqliteStore.close();
    await SqliteStore.initialize(directory.path, migrateLegacyHive: false);
    await openProfile();
    expect(SqliteStore.box('LibraryPlaylists').length, 2);
    expect(SqliteStore.box('LIBFAV').get('song1')['videoId'], 'song1');
    expect(SqliteStore.box('LibraryAlbums').get('album1')['browseId'], 'album1');
    expect(SqliteStore.box('list1').get(0)['videoId'], 'song1');
  });

  test('favorites, playlists, history, cache and playback state are isolated',
      () async {
    await ProfileStorageNamespace.activateAndOpen(
      profileId: 'personal',
      providerId: ProfileStorageNamespace.localProviderId,
    );
    expect(SqliteStore.box('LIBFAV').backend, MusicStoreBackend.hive);
    await SqliteStore.box('LIBFAV')
        .put('track', {'title': 'Personal favorite'});
    await SqliteStore.box('LibraryPlaylists')
        .put('mix', {'title': 'Personal mix'});
    await SqliteStore.box('LIBRP').put('track', {'title': 'Personal history'});
    await SqliteStore.box('SongsCache')
        .put('track', {'title': 'Personal cache'});
    await SqliteStore.box('prevSessionData').put('position', 100);

    await ProfileStorageNamespace.activateAndOpen(
      profileId: 'work',
      providerId: ProfileStorageNamespace.localProviderId,
    );
    expect(SqliteStore.box('LIBFAV').isEmpty, isTrue);
    expect(SqliteStore.box('LibraryPlaylists').isEmpty, isTrue);
    expect(SqliteStore.box('LIBRP').isEmpty, isTrue);
    expect(SqliteStore.box('SongsCache').isEmpty, isTrue);
    expect(SqliteStore.box('prevSessionData').isEmpty, isTrue);
    await SqliteStore.box('LIBFAV').put('track', {'title': 'Work favorite'});

    await ProfileStorageNamespace.activateAndOpen(
      profileId: 'personal',
      providerId: ProfileStorageNamespace.localProviderId,
    );
    expect(
        SqliteStore.box('LIBFAV').get('track')['title'], 'Personal favorite');
    expect(SqliteStore.box('prevSessionData').get('position'), 100);
  });

  test('downloads stay local and are namespaced without entering sync storage',
      () async {
    await ProfileStorageNamespace.activateAndOpen(
      profileId: 'one',
      providerId: ProfileStorageNamespace.localProviderId,
    );
    await SqliteStore.box('SongDownloads')
        .put('track', {'url': r'C:\Music\one.mp3'});
    await ProfileStorageNamespace.activateAndOpen(
      profileId: 'two',
      providerId: ProfileStorageNamespace.localProviderId,
    );
    expect(SqliteStore.box('SongDownloads').containsKey('track'), isFalse);
  });

  test('local song metadata overrides are profile-scoped Hive data', () async {
    await ProfileStorageNamespace.activateAndOpen(
      profileId: 'personal',
      providerId: ProfileStorageNamespace.localProviderId,
    );
    final personalStore = HiveLocalSongMetadataStore();
    await personalStore.initialize('personal');
    await personalStore.write('file-1', {
      'source': 'manual',
      'title': 'Personal title',
    });
    expect(
      SqliteStore.box(HiveLocalSongMetadataStore.boxName).backend,
      MusicStoreBackend.hive,
    );

    await ProfileStorageNamespace.activateAndOpen(
      profileId: 'work',
      providerId: ProfileStorageNamespace.localProviderId,
    );
    final workStore = HiveLocalSongMetadataStore();
    await workStore.initialize('work');
    expect(await workStore.read('file-1'), isNull);

    await ProfileStorageNamespace.activateAndOpen(
      profileId: 'personal',
      providerId: ProfileStorageNamespace.localProviderId,
    );
    final reloaded = HiveLocalSongMetadataStore();
    await reloaded.initialize('personal');
    expect((await reloaded.read('file-1'))?['title'], 'Personal title');
  });

  test('eMusic profile uses SQLite while local data remains in Hive', () async {
    await ProfileStorageNamespace.activateAndOpen(
      profileId: 'local',
      providerId: ProfileStorageNamespace.localProviderId,
    );
    await SqliteStore.box('LIBFAV').put('same-id', {'title': 'Local'});

    await ProfileStorageNamespace.activateAndOpen(
      profileId: 'cloud',
      providerId: 'joss.emusic',
    );
    expect(SqliteStore.box('LIBFAV').backend, MusicStoreBackend.sqlite);
    expect(SqliteStore.box('LIBFAV').containsKey('same-id'), isFalse);
    await SqliteStore.box('LIBFAV').put('same-id', {'title': 'Cloud'});

    await ProfileStorageNamespace.activateAndOpen(
      profileId: 'local',
      providerId: ProfileStorageNamespace.localProviderId,
    );
    expect(SqliteStore.box('LIBFAV').get('same-id')['title'], 'Local');
  });

  test('SQLite recovery data is copied to local Hive without deletion',
      () async {
    ProfileStorageNamespace.activate(
      'local-default',
      providerId: 'joss.emusic',
    );
    await SqliteStore.openBox('LIBFAV');
    await SqliteStore.box('LIBFAV').put('recovered', {'title': 'Preserved'});

    await ProfileStorageNamespace.activateAndOpen(
      profileId: 'local-default',
      providerId: ProfileStorageNamespace.localProviderId,
    );
    expect(SqliteStore.box('LIBFAV').backend, MusicStoreBackend.hive);
    expect(SqliteStore.box('LIBFAV').get('recovered')['title'], 'Preserved');
    expect(
      SqliteStore.database.select(
        "SELECT 1 FROM local_store_entries WHERE box_name = 'profiles__local-default__libfav'",
      ),
      isNotEmpty,
    );
  });
}
