import 'package:audio_service/audio_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:estrella_music/services/storage/sqlite_store.dart';
import 'package:estrella_music/utils/helpers/helper.dart';

import 'package:estrella_music/services/sync/sync_service.dart';
import '/models/media_item_builder.dart';
import '/ui/widgets/create_playlist_dialog.dart';
import 'package:estrella_music/models/playlist.dart';
import 'common_dialog_widget.dart';
import 'snackbar.dart';
import 'package:estrella_music/generated/l10n.dart';

class AddToPlaylist extends StatefulWidget {
  const AddToPlaylist(this.songItems, {super.key});
  final List<MediaItem> songItems;

  @override
  State<AddToPlaylist> createState() => _AddToPlaylistState();

  static Future<void> fromSongMenu(BuildContext context, MediaItem song) async {
    final navigator = Navigator.of(context, rootNavigator: true);
    final sheet = ModalRoute.of(context);
    Navigator.of(context).pop();
    await sheet?.completed;
    if (!navigator.mounted) return;
    await showDialog<void>(
      context: navigator.overlay!.context,
      builder: (_) => AddToPlaylist([song]),
    );
  }
}

class _AddToPlaylistState extends State<AddToPlaylist> {
  late final _playlists = _loadPlaylists();
  bool _saving = false;
  bool _failed = false;

  Future<List<Playlist>> _loadPlaylists() async {
    final box = await SqliteStore.openBox('LibraryPlaylists');
    return box.values.whereType<Map>().map(Playlist.fromJson).toList();
  }

  Future<void> _select(Playlist playlist) async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _failed = false;
    });
    final bool added;
    try {
      added = await _save(widget.songItems, playlist.playlistId);
    } catch (error, stack) {
      printERROR('Error adding songs to playlist: $error\n$stack');
      if (mounted) {
        setState(() {
          _saving = false;
          _failed = true;
        });
      }
      return;
    }
    if (!mounted) return;
    final route = ModalRoute.of(context);
    if (route == null || !route.isActive) return;
    final messenger = ScaffoldMessenger.maybeOf(context);
    final message = snackbar(
      context,
      added ? S.current.songAddedToPlaylistAlert : S.current.songAlreadyExists,
      size: SanckBarSize.MEDIUM,
    );
    if (route.isCurrent) {
      Navigator.of(context).pop();
    } else {
      Navigator.of(context).removeRoute(route);
    }
    messenger?.showSnackBar(message);
  }

  Future<bool> _save(List<MediaItem> songs, String playlistId) async {
    final syncService = Get.find<SyncService>();
    return await syncService.performLocalMutation(() async {
      final box = await SqliteStore.openBox(sanitizeBoxName(playlistId));
      final ids = box.values
          .whereType<Map>()
          .map((item) => item['videoId']?.toString())
          .toSet();
      var added = false;
      for (final song in songs) {
        if (!ids.add(song.id)) continue;
        final track = MediaItemBuilder.toJson(song);
        final position = await box.add(track);
        await syncService.recordPlaylistTrackChange(
          playlistId,
          song.id,
          deleted: false,
          track: track,
          position: position,
        );
        added = true;
      }
      return added;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return CommonDialog(
      child: Container(
        height: 380,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Theme.of(context).colorScheme.surface,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    S.current.addToPlaylist,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _saving
                      ? null
                      : () {
                          Navigator.of(context).pop();
                          showDialog(
                            context: context,
                            builder: (context) => CreateNRenamePlaylistPopup(
                                isCreateNadd: true,
                                songItems: widget.songItems),
                          );
                        },
                  icon: const Icon(Icons.playlist_add),
                  tooltip: S.current.CreateNewPlaylist,
                  style: IconButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.primary,
                    backgroundColor: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.08),
                    padding: const EdgeInsets.all(10),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<List<Playlist>>(
                future: _playlists,
                builder: (context, snapshot) {
                  if (_saving ||
                      snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text(S.current.errorOccuredAlert));
                  }
                  final playlists = snapshot.requireData;
                  if (playlists.isEmpty) {
                    return Center(child: Text(S.current.noLibPlaylist));
                  }
                  return Column(children: [
                    if (_failed)
                      Text(S.current.errorOccuredAlert,
                          style: TextStyle(color: colors.error)),
                    Expanded(
                        child: ListView.separated(
                      itemCount: playlists.length,
                      separatorBuilder: (_, index) => const SizedBox(height: 8),
                      itemBuilder: (_, index) {
                        final playlist = playlists[index];
                        final cloud = playlist.isCloudPlaylist;
                        return TextButton(
                          key: ValueKey(playlist.playlistId),
                          onPressed: () => _select(playlist),
                          style: TextButton.styleFrom(
                            alignment: Alignment.centerLeft,
                            minimumSize: const Size.fromHeight(64),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            foregroundColor: colors.onSurface,
                            backgroundColor: colors.surfaceContainerHigh,
                            overlayColor: colors.primary,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Row(children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                gradient: LinearGradient(
                                    colors: cloud
                                        ? [
                                            Colors.blue.shade600,
                                            Colors.indigo.shade400
                                          ]
                                        : [
                                            Colors.purple.shade600,
                                            Colors.pink.shade400
                                          ]),
                              ),
                              child: const Icon(Icons.music_note_rounded,
                                  color: Colors.white, size: 20),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                                child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(playlist.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14)),
                                const SizedBox(height: 3),
                                Row(children: [
                                  Icon(
                                      cloud
                                          ? Icons.cloud_done_rounded
                                          : Icons.phone_android_rounded,
                                      size: 13,
                                      color: cloud
                                          ? Colors.blue.shade400
                                          : Colors.green.shade400),
                                  const SizedBox(width: 4),
                                  Text(cloud ? "Cloud" : "Local",
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: colors.onSurfaceVariant)),
                                ]),
                              ],
                            )),
                            Icon(Icons.chevron_right_rounded,
                                color: colors.onSurfaceVariant),
                          ]),
                        );
                      },
                    )),
                  ]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
