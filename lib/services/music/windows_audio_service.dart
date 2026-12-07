import 'dart:async';

import 'package:get/get.dart';
import 'package:estrella_music/utils/helpers/helper.dart';
import 'package:smtc_windows/smtc_windows.dart';

import 'package:estrella_music/ui/player/player_controller.dart';

class WindowsAudioService extends GetxService {
  late SMTCWindows smtc;
  final playerController = Get.find<PlayerController>();
  final List<StreamSubscription<dynamic>> _subscriptions = [];

  @override
  void onInit() {
    _initService();
    super.onInit();
  }

  void _initService() {
    smtc = SMTCWindows(
      enabled: false,
    );
    try {
      _subscriptions.add(smtc.buttonPressStream.listen((event) {
        switch (event) {
          case PressedButton.play:
            playerController.play();
            smtc.setPlaybackStatus(PlaybackStatus.Playing);
            break;
          case PressedButton.pause:
            playerController.pause();
            smtc.setPlaybackStatus(PlaybackStatus.Paused);
            break;
          case PressedButton.next:
            playerController.next();
            break;
          case PressedButton.previous:
            playerController.prev();
            break;

          default:
            break;
        }
      }));
    } catch (e) {
      printERROR("Error: $e");
    }

    _subscriptions.add(playerController.buttonState.listen((state) {
      switch (state) {
        case PlayButtonState.playing:
          smtc.setPlaybackStatus(PlaybackStatus.Playing);
          break;
        case PlayButtonState.paused:
          smtc.setPlaybackStatus(PlaybackStatus.Paused);
          break;
        case PlayButtonState.loading:
          smtc.setPlaybackStatus(PlaybackStatus.Paused);
          break;
      }
    }));

    _subscriptions.add(playerController.progressBarStatus.listen((status) {
      smtc.setPosition(status.current);
    }));

    _subscriptions.add(playerController.currentSong.listen((song) async {
      if (song != null) {
        if (!smtc.enabled) await smtc.enableSmtc();
        await smtc.updateMetadata(
          MusicMetadata(
            title: song.title,
            album: song.album,
            albumArtist: song.artist,
            artist: song.artist,
            thumbnail: song.artUri?.toString() ?? '',
          ),
        );
        smtc.setEndTime(playerController.progressBarStatus.value.total);
      }
    }));
  }

  @override
  void onClose() {
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    _subscriptions.clear();
    smtc.clearMetadata();
    smtc.disableSmtc();
    smtc.dispose();
    super.onClose();
  }
}
