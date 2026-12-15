// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'package:audio_service/audio_service.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:window_manager/legacy.dart';
import 'package:window_manager/window_manager.dart'
    show MaximizeButtonArea;

import 'package:estrella_music/generated/l10n.dart';
import 'package:estrella_music/models/album.dart';
import 'package:estrella_music/models/artist.dart';
import 'package:estrella_music/models/playlist.dart';
import 'package:estrella_music/music_provider/music_catalog_service.dart';
import 'package:estrella_music/ui/navigator.dart';
import 'package:estrella_music/ui/player/player_controller.dart';
import 'package:estrella_music/ui/screens/Friends/friends_management_screen.dart';
import 'package:estrella_music/ui/screens/Home/home_screen_controller.dart';
import 'package:estrella_music/ui/screens/Search/search_screen_controller.dart';
import 'package:estrella_music/ui/screens/Settings/settings_screen.dart';
import 'package:estrella_music/ui/widgets/image_widget.dart';

const double kDesktopTitleBarHeight = 44.0;

/// Custom Windows/Desktop title bar replacing the plain native caption bar.
///
/// Includes drag-to-move, double-click to maximize/restore, contextual back
/// navigation, quick search pill, and Windows 11-style window controls.
class DesktopTitleBar extends StatefulWidget {
  const DesktopTitleBar({super.key});

  @override
  State<DesktopTitleBar> createState() => _DesktopTitleBarState();
}

class _DesktopTitleBarState extends State<DesktopTitleBar> with WindowListener {
  bool _isMaximized = false;

  @override
  void initState() {
    super.initState();
    windowManager.addListener(this);
    HardwareKeyboard.instance.addHandler(_handleGlobalShortcut);
    _syncMaximizedState();
  }

  bool _isSearchModalOpen = false;

  bool _handleGlobalShortcut(KeyEvent event) {
    if (event is! KeyDownEvent) return false;
    if (event.logicalKey == LogicalKeyboardKey.keyK &&
        HardwareKeyboard.instance.isControlPressed) {
      _openSearchModal();
      return true;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape &&
        !_isSearchModalOpen &&
        Get.isRegistered<PlayerController>()) {
      final playerController = Get.find<PlayerController>();
      if (playerController.hasOpenPlayerOverlay) {
        playerController.dismissPlayerOverlayIfOpen();
        return true;
      }
    }
    if (HardwareKeyboard.instance.isAltPressed) {
      if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
        ScreenNavigationHistory.goBack();
        return true;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
        ScreenNavigationHistory.goForward();
        return true;
      }
    }
    return false;
  }

  Future<void> _syncMaximizedState() async {
    try {
      final maximized = await windowManager.isMaximized();
      if (mounted && maximized != _isMaximized) {
        setState(() => _isMaximized = maximized);
      }
    } catch (_) {}
  }

  @override
  void onWindowMaximize() {
    if (mounted) setState(() => _isMaximized = true);
  }

  @override
  void onWindowUnmaximize() {
    if (mounted) setState(() => _isMaximized = false);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_handleGlobalShortcut);
    windowManager.removeListener(this);
    super.dispose();
  }

  Future<void> _openSearchModal() async {
    if (_isSearchModalOpen || !Get.isRegistered<HomeScreenController>()) {
      return;
    }
    final dialogContext = Get.overlayContext ??
        Get.key.currentContext ??
        Get.nestedKey(ScreenNavigationSetup.id)?.currentContext;
    if (dialogContext == null) return;

    _isSearchModalOpen = true;
    final searchCtrl = Get.isRegistered<SearchScreenController>()
        ? Get.find<SearchScreenController>()
        : Get.put(SearchScreenController());
    try {
      await showDialog<void>(
        context: dialogContext,
        barrierColor: Colors.black54,
        builder: (_) => _DesktopSearchModal(searchCtrl: searchCtrl),
      );
    } finally {
      _isSearchModalOpen = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final hasHome = Get.isRegistered<HomeScreenController>();

    return Material(
      color: cs.surface,
      child: Container(
        height: kDesktopTitleBarHeight,
        color: cs.surface,
        child: Row(
          children: [
            // Left: Brand + optional Back button (draggable)
            Expanded(
              child: DragToMoveArea(
                child: Row(
                  children: [
                    const SizedBox(width: 12),
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [cs.primary, cs.tertiary],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Icon(
                        Icons.music_note_rounded,
                        size: 15,
                        color: cs.onPrimary,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Text(
                      'Estrella Music',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                        color: cs.onSurface,
                      ),
                    ),
                    if (hasHome) ...[
                      const SizedBox(width: 10),
                      Obx(() {
                        final hasPlayerOverlay =
                            Get.isRegistered<PlayerController>() &&
                                Get.find<PlayerController>()
                                    .hasOpenPlayerOverlay;
                        return _TitleBarIconButton(
                          icon: Icons.arrow_back_rounded,
                          tooltip: MaterialLocalizations.of(context)
                              .backButtonTooltip,
                          enabled: ScreenNavigationHistory.canGoBack.value ||
                              hasPlayerOverlay,
                          onPressed: () {
                            ScreenNavigationHistory.goBack();
                          },
                        );
                      }),
                      Obx(() => _TitleBarIconButton(
                            icon: Icons.arrow_forward_rounded,
                            tooltip: 'Adelante',
                            enabled: ScreenNavigationHistory.canGoForward.value,
                            onPressed: () {
                              ScreenNavigationHistory.goForward();
                            },
                          )),
                    ],
                  ],
                ),
              ),
            ),

            // Center: Command-Palette Search Trigger
            if (hasHome)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420, minWidth: 220),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: _TitleBarSearchTrigger(onTap: _openSearchModal),
                ),
              ),

            // Right: Drag area + quick actions + Windows 11 caption buttons
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(child: DragToMoveArea(child: SizedBox.expand())),
                  if (hasHome) ...[
                    _TitleBarIconButton(
                      icon: Icons.group_outlined,
                      tooltip: S.current.friends,
                      onPressed: () {
                        Get.to(
                          () => const FriendsManagementScreen(),
                          id: ScreenNavigationSetup.id,
                          transition: Transition.rightToLeft,
                        );
                      },
                    ),
                    _TitleBarIconButton(
                      icon: Icons.settings_outlined,
                      tooltip: S.current.settings,
                      onPressed: () {
                        Get.to(
                          () => const SettingsScreen(isBottomNavActive: false),
                          id: ScreenNavigationSetup.id,
                          transition: Transition.rightToLeft,
                        );
                      },
                    ),
                    Container(
                      width: 1,
                      height: 18,
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      color: cs.outlineVariant.withValues(alpha: 0.35),
                    ),
                  ],
                  _WindowCaptionButton(
                    tooltip: 'Minimizar',
                    icon: Icons.remove_rounded,
                    iconSize: 17,
                    onPressed: () => windowManager.minimize(),
                  ),
                  MaximizeButtonArea(
                    child: _WindowCaptionButton(
                      tooltip: _isMaximized ? 'Restaurar' : 'Maximizar',
                      icon: _isMaximized
                          ? Icons.filter_none_rounded
                          : Icons.crop_square_rounded,
                      iconSize: _isMaximized ? 13 : 15,
                      onPressed: () async {
                        if (await windowManager.isMaximized()) {
                          await windowManager.unmaximize();
                        } else {
                          await windowManager.maximize();
                        }
                      },
                    ),
                  ),
                  _WindowCaptionButton(
                    tooltip: 'Cerrar',
                    icon: Icons.close_rounded,
                    iconSize: 17,
                    isClose: true,
                    onPressed: () => windowManager.close(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TitleBarSearchTrigger extends StatefulWidget {
  const _TitleBarSearchTrigger({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_TitleBarSearchTrigger> createState() => _TitleBarSearchTriggerState();
}

class _TitleBarSearchTriggerState extends State<_TitleBarSearchTrigger> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: _hovered
                ? cs.surfaceContainerHighest
                : cs.surfaceContainerHigh.withValues(alpha: 0.75),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: _hovered
                  ? cs.primary.withValues(alpha: 0.45)
                  : cs.outlineVariant.withValues(alpha: 0.35),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.search_rounded,
                size: 16,
                color: cs.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  S.current.searchDes,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tt.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(left: 6),
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                decoration: BoxDecoration(
                  color: cs.surfaceContainer,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                    color: cs.outlineVariant.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  'Ctrl+K',
                  style: tt.labelSmall?.copyWith(
                    fontSize: 10,
                    color: cs.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DesktopSearchModal extends StatefulWidget {
  const _DesktopSearchModal({required this.searchCtrl});

  final SearchScreenController searchCtrl;

  @override
  State<_DesktopSearchModal> createState() => _DesktopSearchModalState();
}

class _DesktopSearchModalState extends State<_DesktopSearchModal> {
  late final TextEditingController _inputController;
  late final FocusNode _focusNode;
  int _selectedFilterIndex = 0;
  Timer? _debounce;
  bool _isSearching = false;
  int _searchGeneration = 0;
  Map<String, List<dynamic>> _groupedResults = {};

  static const _filters = <({String label, String? apiFilter})>[
    (label: 'Todo', apiFilter: null),
    (label: 'Canciones', apiFilter: 'songs'),
    (label: 'Álbumes', apiFilter: 'albums'),
    (label: 'Artistas', apiFilter: 'artists'),
    (label: 'Playlists', apiFilter: 'community_playlists'),
    (label: 'Podcasts', apiFilter: 'podcasts'),
  ];

  @override
  void initState() {
    super.initState();
    _inputController = TextEditingController(
      text: widget.searchCtrl.textInputController.text,
    );
    _focusNode = FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusNode.requestFocus();
        if (_inputController.text.trim().length >= 2) {
          _runLiveSearch(_inputController.text);
        }
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _inputController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onQueryChanged(String val) {
    widget.searchCtrl.textInputController.text = val;
    widget.searchCtrl.onChanged(val);
    setState(() {});

    _debounce?.cancel();
    final trimmed = val.trim();
    if (trimmed.length < 2 || trimmed.contains('https://')) {
      setState(() {
        _isSearching = false;
        _groupedResults = {};
      });
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 350), () {
      _runLiveSearch(trimmed);
    });
  }

  Future<void> _runLiveSearch(String raw) async {
    final query = raw.trim();
    if (query.length < 2 || !Get.isRegistered<MusicCatalogService>()) return;

    final gen = ++_searchGeneration;
    setState(() => _isSearching = true);

    try {
      final catalog = Get.find<MusicCatalogService>();
      final filter = _filters[_selectedFilterIndex].apiFilter;
      final res = await catalog.search(query, filter: filter, limit: 25);
      if (!mounted || gen != _searchGeneration) return;

      final grouped = <String, List<dynamic>>{};
      res.forEach((key, value) {
        if (key == 'params' || key == 'searchEndpoint') return;
        if (value is List && value.isNotEmpty) {
          grouped[key] = value;
        }
      });

      setState(() {
        _groupedResults = grouped;
        _isSearching = false;
      });
    } catch (_) {
      if (!mounted || gen != _searchGeneration) return;
      setState(() => _isSearching = false);
    }
  }

  void _submitQuery(String raw) {
    final query = raw.trim();
    if (query.isEmpty) return;
    if (query.contains('https://')) {
      widget.searchCtrl.filterLinks(Uri.parse(query));
      widget.searchCtrl.reset();
      Get.back();
      return;
    }
    widget.searchCtrl.addToHistryQueryList(query);
    Get.back();
    Get.toNamed(
      ScreenNavigationSetup.searchResultScreen,
      id: ScreenNavigationSetup.id,
      arguments: query,
    );
  }

  void _openItem(dynamic item) {
    final query = _inputController.text.trim();
    if (query.isNotEmpty) {
      widget.searchCtrl.addToHistryQueryList(query);
    }
    if (item is MediaItem) {
      Get.find<PlayerController>().pushSongToQueue(item);
      Get.back();
    } else if (item is Album) {
      Get.back();
      Get.toNamed(
        ScreenNavigationSetup.albumScreen,
        id: ScreenNavigationSetup.id,
        arguments: (item, item.browseId),
      );
    } else if (item is Artist) {
      Get.back();
      Get.toNamed(
        ScreenNavigationSetup.artistScreen,
        id: ScreenNavigationSetup.id,
        arguments: [false, item],
      );
    } else if (item is Playlist) {
      Get.back();
      Get.toNamed(
        ScreenNavigationSetup.playlistScreen,
        id: ScreenNavigationSetup.id,
        arguments: [item, item.playlistId],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Dialog(
      backgroundColor: cs.surfaceContainerHigh,
      elevation: 16,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: cs.outlineVariant.withValues(alpha: 0.35),
          width: 1,
        ),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700, maxHeight: 580),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Top Search Input ───────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 12, 8),
              child: Row(
                children: [
                  Icon(Icons.search_rounded, size: 22, color: cs.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _inputController,
                      focusNode: _focusNode,
                      style: tt.titleMedium?.copyWith(
                        color: cs.onSurface,
                        fontWeight: FontWeight.w500,
                      ),
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: S.current.searchDes,
                        hintStyle: tt.titleMedium?.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                      onChanged: _onQueryChanged,
                      onSubmitted: _submitQuery,
                    ),
                  ),
                  if (_inputController.text.isNotEmpty)
                    TextButton(
                      onPressed: () {
                        _debounce?.cancel();
                        _inputController.clear();
                        widget.searchCtrl.reset();
                        setState(() {
                          _isSearching = false;
                          _groupedResults = {};
                        });
                        _focusNode.requestFocus();
                      },
                      child: const Text('Limpiar'),
                    ),
                  IconButton(
                    onPressed: Get.back,
                    icon: const Icon(Icons.close_rounded, size: 20),
                  ),
                ],
              ),
            ),

            // ── Filter Chips Row ───────────────────────────────────────────
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final selected = _selectedFilterIndex == index;
                  return ChoiceChip(
                    label: Text(_filters[index].label),
                    selected: selected,
                    showCheckmark: false,
                    selectedColor: cs.primaryContainer,
                    labelStyle: TextStyle(
                      color: selected
                          ? cs.onPrimaryContainer
                          : cs.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                      fontSize: 12.5,
                    ),
                    onSelected: (_) {
                      setState(() => _selectedFilterIndex = index);
                      final q = _inputController.text.trim();
                      if (q.length >= 2) {
                        _runLiveSearch(q);
                      }
                    },
                  );
                },
              ),
            ),

            Divider(
              height: 1,
              color: cs.outlineVariant.withValues(alpha: 0.25),
            ),

            // ── Live Results / Suggestions / History Body ──────────────────
            Flexible(
              child: Obx(() {
                final query = _inputController.text.trim();

                if (query.isEmpty) {
                  final history = widget.searchCtrl.historyQuerylist;
                  if (history.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.all(28),
                      child: Center(
                        child: Text(
                          'Escribe para buscar canciones, álbumes o artistas',
                          style: tt.bodyMedium?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ),
                    );
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
                    itemCount: history.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                          child: Text(
                            'BÚSQUEDAS RECIENTES',
                            style: tt.labelSmall?.copyWith(
                              color: cs.primary,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.7,
                            ),
                          ),
                        );
                      }
                      final item = history[index - 1].toString();
                      return ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        leading: Icon(Icons.history_rounded,
                            size: 20, color: cs.onSurfaceVariant),
                        title: Text(item,
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                        onTap: () {
                          _inputController.text = item;
                          _onQueryChanged(item);
                        },
                      );
                    },
                  );
                }

                if (_isSearching && _groupedResults.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(36),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                final suggestions = widget.searchCtrl.suggestionList;

                return ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
                  children: [
                    if (suggestions.isNotEmpty) ...[
                      SizedBox(
                        height: 36,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: suggestions.take(6).length,
                          separatorBuilder: (_, __) => const SizedBox(width: 6),
                          itemBuilder: (context, index) {
                            final sug = suggestions[index].toString();
                            return ActionChip(
                              avatar: const Icon(Icons.search_rounded, size: 14),
                              label: Text(
                                sug,
                                style: const TextStyle(fontSize: 12),
                              ),
                              onPressed: () {
                                _inputController.text = sug;
                                _inputController.selection =
                                    TextSelection.fromPosition(
                                  TextPosition(offset: sug.length),
                                );
                                _onQueryChanged(sug);
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                    if (_isSearching)
                      const Padding(
                        padding: EdgeInsets.only(bottom: 8),
                        child: LinearProgressIndicator(minHeight: 2),
                      ),
                    if (_groupedResults.isEmpty && !_isSearching)
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Center(
                          child: Text(
                            'Sin resultados para «$query»',
                            style: tt.bodyMedium?.copyWith(
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                        ),
                      )
                    else
                      for (final entry in _groupedResults.entries) ...[
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
                          child: Text(
                            entry.key.toUpperCase(),
                            style: tt.labelSmall?.copyWith(
                              color: cs.primary,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ),
                        for (final item in entry.value.take(15))
                          _SearchResultRow(
                            item: item,
                            onTap: () => _openItem(item),
                          ),
                      ],
                  ],
                );
              }),
            ),

            // ── Bottom CTA ─────────────────────────────────────────────────
            if (_inputController.text.trim().isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: FilledButton.icon(
                    onPressed: () => _submitQuery(_inputController.text),
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.search_rounded, size: 18),
                    label: Text(
                      'Ver resultados de «${_inputController.text.trim()}»',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SearchResultRow extends StatelessWidget {
  const _SearchResultRow({required this.item, required this.onTap});

  final dynamic item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    String title = '';
    String subtitle = '';
    Widget leading;

    if (item is MediaItem) {
      title = item.title;
      subtitle = item.artist ?? item.album ?? 'Canción';
      leading = ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: ImageWidget(size: 44, song: item),
      );
    } else if (item is Album) {
      title = item.title;
      final artist = (item.artists != null && item.artists!.isNotEmpty)
          ? item.artists!.first['name']?.toString() ?? ''
          : '';
      subtitle = artist.isNotEmpty ? 'Álbum • $artist' : 'Álbum';
      leading = ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: ImageWidget(size: 44, album: item),
      );
    } else if (item is Artist) {
      title = item.name;
      subtitle = item.subscribers ?? 'Artista';
      leading = ClipOval(
        child: ImageWidget(size: 44, artist: item),
      );
    } else if (item is Playlist) {
      title = item.title;
      subtitle = item.description ?? 'Playlist';
      leading = ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: ImageWidget(size: 44, playlist: item),
      );
    } else {
      return const SizedBox.shrink();
    }

    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      leading: leading,
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: tt.bodyMedium?.copyWith(
          color: cs.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
      ),
      trailing: Icon(
        item is MediaItem ? Icons.play_arrow_rounded : Icons.chevron_right_rounded,
        size: 20,
        color: cs.onSurfaceVariant,
      ),
      onTap: onTap,
    );
  }
}

class _TitleBarIconButton extends StatefulWidget {
  const _TitleBarIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.enabled = true,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final bool enabled;

  @override
  State<_TitleBarIconButton> createState() => _TitleBarIconButtonState();
}

class _TitleBarIconButtonState extends State<_TitleBarIconButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return MouseRegion(
      cursor: widget.enabled ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.enabled ? widget.onPressed : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          width: 32,
          height: 30,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: widget.enabled && _hovered
                ? cs.onSurface.withValues(alpha: 0.08)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            widget.icon,
            size: 17,
            color: !widget.enabled
                ? cs.onSurfaceVariant.withValues(alpha: 0.3)
                : (_hovered ? cs.onSurface : cs.onSurfaceVariant),
          ),
        ),
      ),
    );
  }
}

class _WindowCaptionButton extends StatefulWidget {
  const _WindowCaptionButton({
    required this.tooltip,
    required this.icon,
    required this.iconSize,
    required this.onPressed,
    this.isClose = false,
  });

  final String tooltip;
  final IconData icon;
  final double iconSize;
  final VoidCallback onPressed;
  final bool isClose;

  @override
  State<_WindowCaptionButton> createState() => _WindowCaptionButtonState();
}

class _WindowCaptionButtonState extends State<_WindowCaptionButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bgColor = _hovered
        ? (widget.isClose
            ? const Color(0xFFE81123)
            : cs.onSurface.withValues(alpha: 0.08))
        : Colors.transparent;
    final fgColor = _hovered && widget.isClose
        ? Colors.white
        : cs.onSurface.withValues(alpha: _hovered ? 1.0 : 0.85);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 130),
          width: 46,
          height: kDesktopTitleBarHeight,
          color: bgColor,
          child: Center(
            child: Icon(
              widget.icon,
              size: widget.iconSize,
              color: fgColor,
            ),
          ),
        ),
      ),
    );
  }
}
