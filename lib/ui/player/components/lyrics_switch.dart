import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:estrella_music/generated/l10n.dart';

import 'package:estrella_music/ui/player/player_controller.dart';

class LyricsSwitch extends StatelessWidget {
  const LyricsSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final PlayerController playerController = Get.find<PlayerController>();
    return Obx(
      () => playerController.showLyricsflag.value
          ? Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: SegmentedButton<int>(
                segments: [
                  ButtonSegment(value: 0, label: Text(S.current.synced)),
                  ButtonSegment(value: 1, label: Text(S.current.plain)),
                ],
                selected: {playerController.lyricsMode.value},
                onSelectionChanged: (selection) =>
                    playerController.changeLyricsMode(selection.first),
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}
