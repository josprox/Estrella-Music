import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:estrella_music/ui/screens/Home/home_screen_controller.dart';
import 'package:estrella_music/generated/l10n.dart';
import 'package:estrella_music/ui/screens/Settings/settings_screen.dart';
import 'package:estrella_music/ui/navigator.dart';
import 'package:estrella_music/services/auth/auth_service.dart';
import 'package:estrella_music/ui/screens/Settings/settings_screen_controller.dart';
import 'package:estrella_music/ui/profiles/profile_switcher.dart';

/// Material 3 Expressive side navigation rail — solid surface, toggleable on desktop.
class SideNavBar extends StatefulWidget {
  const SideNavBar({super.key});

  @override
  State<SideNavBar> createState() => _SideNavBarState();
}

class _SideNavBarState extends State<SideNavBar> {
  bool _userCollapsed = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final canExpand = size.width >= 1060;
    final homeScreenController = Get.find<HomeScreenController>();
    final settingsScreenController = Get.find<SettingsScreenController>();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final bool isExpanded = canExpand && !_userCollapsed;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeInOutCubicEmphasized,
      width: isExpanded ? 236.0 : 78.0,
      child: Material(
        color: colorScheme.surface,
        elevation: 0,
        child: Obx(() {
          return Column(
              children: [
                // ── Header ────────────────────────────────────────────────────
                _buildHeader(
                  isExpanded,
                  canExpand,
                  colorScheme,
                  settingsScreenController,
                ),
                const SizedBox(height: 6),

                // ── Nav Items ─────────────────────────────────────────────────
                Expanded(
                  child: ListView(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    physics: const ClampingScrollPhysics(),
                    children: [
                      _SideBarNavItem(
                        icon: Icons.home_outlined,
                        activeIcon: Icons.home_rounded,
                        label: S.current.home,
                        isSelected: homeScreenController.tabIndex.value == 0,
                        isExpanded: isExpanded,
                        onTap: () =>
                            homeScreenController.onSideBarTabSelected(0),
                      ),
                      const SizedBox(height: 4),
                      _SideBarNavItem(
                        icon: Icons.audiotrack_outlined,
                        activeIcon: Icons.audiotrack_rounded,
                        label: S.current.songs,
                        isSelected: homeScreenController.tabIndex.value == 1,
                        isExpanded: isExpanded,
                        onTap: () =>
                            homeScreenController.onSideBarTabSelected(1),
                      ),
                      if (!GetPlatform.isDesktop) ...[
                        const SizedBox(height: 4),
                        _SideBarNavItem(
                          icon: Icons.search_outlined,
                          activeIcon: Icons.search_rounded,
                          label: S.current.search,
                          isSelected: homeScreenController.tabIndex.value == 2,
                          isExpanded: isExpanded,
                          onTap: () =>
                              homeScreenController.onSideBarTabSelected(2),
                        ),
                      ],
                      const SizedBox(height: 4),
                      _SideBarNavItem(
                        icon: Icons.album_outlined,
                        activeIcon: Icons.album_rounded,
                        label: S.current.albums,
                        isSelected: homeScreenController.tabIndex.value == 3,
                        isExpanded: isExpanded,
                        onTap: () =>
                            homeScreenController.onSideBarTabSelected(3),
                      ),
                      const SizedBox(height: 4),
                      _SideBarNavItem(
                        icon: Icons.people_outline,
                        activeIcon: Icons.people_rounded,
                        label: S.current.artists,
                        isSelected: homeScreenController.tabIndex.value == 4,
                        isExpanded: isExpanded,
                        onTap: () =>
                            homeScreenController.onSideBarTabSelected(4),
                      ),
                      const SizedBox(height: 4),
                      _SideBarNavItem(
                        icon: Icons.library_music_outlined,
                        activeIcon: Icons.library_music_rounded,
                        label: S.current.playlists,
                        isSelected: homeScreenController.tabIndex.value == 5,
                        isExpanded: isExpanded,
                        onTap: () =>
                            homeScreenController.onSideBarTabSelected(5),
                      ),
                      const SizedBox(height: 4),
                      _SideBarNavItem(
                        icon: Icons.settings_outlined,
                        activeIcon: Icons.settings_rounded,
                        label: S.current.settings,
                        isSelected: false,
                        isExpanded: isExpanded,
                        onTap: () {
                          ScreenNavigationHistory.popToHomeRoot();
                          Get.to(
                            () =>
                                const SettingsScreen(isBottomNavActive: false),
                            id: ScreenNavigationSetup.id,
                            transition: Transition.rightToLeft,
                          );
                        },
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ProfileSwitcher(expanded: isExpanded),
                ),
                const SizedBox(height: 8),

                // ── Account section ───────────────────────────────────────────
                _buildProfileSection(isExpanded, colorScheme),
                const SizedBox(height: 8),
              ],
            );
          }),
      ),
    );
  }

  Widget _buildHeader(
    bool isExpanded,
    bool canExpand,
    ColorScheme colorScheme,
    SettingsScreenController settingsScreenController,
  ) {
    return Container(
      height: 60,
      padding: EdgeInsets.symmetric(
        horizontal: isExpanded ? 16 : 12,
      ),
      child: Row(
        mainAxisAlignment:
            isExpanded ? MainAxisAlignment.spaceBetween : MainAxisAlignment.center,
        children: [
          if (isExpanded)
            Expanded(
              child: Text(
                'Tu biblioteca',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          if (canExpand)
            Tooltip(
              message: isExpanded ? 'Contraer barra' : 'Expandir barra',
              child: IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: () => setState(() => _userCollapsed = !_userCollapsed),
                icon: Icon(
                  isExpanded
                      ? Icons.menu_open_rounded
                      : Icons.menu_rounded,
                  size: 20,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            )
          else
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                Icons.music_note_rounded,
                color: colorScheme.onPrimaryContainer,
                size: 20,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildProfileSection(bool isExpanded, ColorScheme colorScheme) {
    final authService = Get.find<AuthService>();
    return Obx(() {
      final isLoggedIn = authService.isAuthenticated.value;
      final name = authService.displayName;
      final email = authService.emailLabel;
      final initial = name.isNotEmpty ? name[0].toUpperCase() : 'U';

      return Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: colorScheme.outlineVariant.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
        ),
        child: InkWell(
          onTap: () {
            Get.to(
              () => const SettingsScreen(isBottomNavActive: false),
              id: ScreenNavigationSetup.id,
              transition: Transition.rightToLeft,
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
            child: Row(
              mainAxisAlignment: isExpanded
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.center,
              children: [
                // Avatar circle
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isLoggedIn
                        ? colorScheme.primaryContainer
                        : colorScheme.surfaceContainerHighest,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colorScheme.primary.withValues(alpha: 0.2),
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      initial,
                      style: TextStyle(
                        color: isLoggedIn
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                if (isExpanded) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          email,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w400,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 16,
                    color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    });
  }
}

class _SideBarNavItem extends StatefulWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isSelected;
  final bool isExpanded;
  final VoidCallback onTap;

  const _SideBarNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isSelected,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  State<_SideBarNavItem> createState() => _SideBarNavItemState();
}

class _SideBarNavItemState extends State<_SideBarNavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final bg = widget.isSelected
        ? colorScheme.secondaryContainer
        : _isHovered
            ? colorScheme.secondaryContainer.withValues(alpha: 0.4)
            : Colors.transparent;

    final iconColor = widget.isSelected
        ? colorScheme.onSecondaryContainer
        : _isHovered
            ? colorScheme.onSecondaryContainer.withValues(alpha: 0.8)
            : colorScheme.onSurfaceVariant;

    final textColor = widget.isSelected
        ? colorScheme.onSecondaryContainer
        : _isHovered
            ? colorScheme.onSurface
            : colorScheme.onSurfaceVariant;

    final navTile = MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: bg,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: widget.isExpanded ? 14 : 0,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (widget.isSelected)
                Positioned(
                  left: 3,
                  top: 12,
                  bottom: 12,
                  width: 3.5,
                  child: Container(
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              Row(
                mainAxisAlignment: widget.isExpanded
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                children: [
                  if (widget.isExpanded) const SizedBox(width: 8),
                  AnimatedScale(
                    scale: widget.isSelected ? 1.08 : (_isHovered ? 1.04 : 1.0),
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOutCubic,
                    child: Icon(
                      widget.isSelected ? widget.activeIcon : widget.icon,
                      color: iconColor,
                      size: 22,
                    ),
                  ),
                  if (widget.isExpanded) ...[
                    const SizedBox(width: 14),
                    Expanded(
                      child: AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 180),
                        style: theme.textTheme.labelLarge!.copyWith(
                          color: textColor,
                          fontWeight: widget.isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                        child: Text(
                          widget.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (!widget.isExpanded) {
      return Tooltip(
        message: widget.label,
        waitDuration: const Duration(milliseconds: 350),
        child: navTile,
      );
    }
    return navTile;
  }
}
