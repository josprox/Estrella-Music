import 'package:animations/animations.dart';
import 'package:material_ui/material_ui.dart';

class AnimatedScreenTransition extends StatelessWidget {
  const AnimatedScreenTransition(
      {super.key,
      this.enabled = true,
      this.resverse = false,
      this.horizontalTransition = false,
      required this.child});
  final bool enabled;
  final bool resverse;
  final Widget child;
  final bool horizontalTransition;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    if (!enabled) return ColoredBox(color: surface, child: child);
    Tween<Offset> forwardTween;
    Tween<Offset> reverseTween;
    if (horizontalTransition) {
      forwardTween = resverse
          ? Tween<Offset>(begin: Offset.zero, end: const Offset(-1, 0))
          : Tween<Offset>(begin: Offset.zero, end: const Offset(1, 0));
      reverseTween = resverse
          ? Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
          : Tween<Offset>(begin: const Offset(-1, 0), end: Offset.zero);
    } else {
      forwardTween = resverse
          ? Tween<Offset>(begin: Offset.zero, end: const Offset(0, -1))
          : Tween<Offset>(begin: Offset.zero, end: const Offset(0, 1));
      reverseTween = resverse
          ? Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
          : Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero);
    }
    return ColoredBox(
      color: surface,
      child: PageTransitionSwitcher(
        duration: horizontalTransition
            ? const Duration(milliseconds: 400)
            : const Duration(milliseconds: 450),
        transitionBuilder: (child, primaryAnimation, secondaryAnimation) {
          // Move both tabs together so the incoming tab fills the space
          // vacated by the outgoing tab throughout the slide.
          return SlideTransition(
            position: forwardTween
                .chain(CurveTween(curve: Curves.easeOutCubic))
                .animate(secondaryAnimation),
            child: SlideTransition(
              position: reverseTween
                  .chain(CurveTween(curve: Curves.easeOutCubic))
                  .animate(primaryAnimation),
              child: ColoredBox(color: surface, child: child),
            ),
          );
        },
        child: child,
      ),
    );
  }
}
