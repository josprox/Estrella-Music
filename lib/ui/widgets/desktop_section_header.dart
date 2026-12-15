import 'package:material_ui/material_ui.dart';
import 'package:estrella_music/ui/theme/app_layout.dart';

/// Shared section header with optional desktop horizontal scroll arrow buttons.
class DesktopSectionHeader extends StatelessWidget {
  const DesktopSectionHeader({
    super.key,
    required this.title,
    this.scrollController,
    this.trailing,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    this.scrollStep = 420.0,
  });

  final String title;
  final ScrollController? scrollController;
  final Widget? trailing;
  final EdgeInsetsGeometry padding;
  final double scrollStep;

  void _scrollBy(double delta) {
    final controller = scrollController;
    if (controller == null || !controller.hasClients) return;
    final target = (controller.offset + delta).clamp(
      0.0,
      controller.position.maxScrollExtent,
    );
    controller.animateTo(
      target,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDesktopLayout = AppLayout.isExpanded(context);

    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
                fontSize: isDesktopLayout ? 22 : null,
                color: cs.onSurface,
              ),
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 8),
            trailing!,
          ],
          if (isDesktopLayout && scrollController != null) ...[
            const SizedBox(width: 8),
            _ScrollArrowButton(
              icon: Icons.chevron_left_rounded,
              tooltip: 'Anterior',
              onTap: () => _scrollBy(-scrollStep),
            ),
            const SizedBox(width: 6),
            _ScrollArrowButton(
              icon: Icons.chevron_right_rounded,
              tooltip: 'Siguiente',
              onTap: () => _scrollBy(scrollStep),
            ),
          ],
        ],
      ),
    );
  }
}

class _ScrollArrowButton extends StatefulWidget {
  const _ScrollArrowButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  State<_ScrollArrowButton> createState() => _ScrollArrowButtonState();
}

class _ScrollArrowButtonState extends State<_ScrollArrowButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Tooltip(
      message: widget.tooltip,
      waitDuration: const Duration(milliseconds: 500),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _hovered
                  ? cs.surfaceContainerHighest
                  : cs.surfaceContainerHigh.withValues(alpha: 0.7),
              border: Border.all(
                color: cs.outlineVariant.withValues(alpha: 0.35),
                width: 1,
              ),
            ),
            child: Icon(
              widget.icon,
              size: 19,
              color: _hovered ? cs.onSurface : cs.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
