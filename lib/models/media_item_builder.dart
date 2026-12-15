// ignore_for_file: file_names

import 'package:audio_service/audio_service.dart';
import 'package:estrella_music/models/thumbnail.dart';

class MediaItemBuilder {
  static MediaItem fromJson(dynamic json, {String? url}) {
    String? artistName;
    if (json['artists'] != null) {
      artistName =
          json['artists']?.map((e) => e['name']).toList().join(', ').toString();
    }

    Map? album;
    if (json['album'] != null) {
      if (json['album']['id'] != null) {
        album = json['album'];
      }
    }

    return MediaItem(
        id: json["videoId"],
        title: json["title"],
        duration: json['duration'] != null
            ? Duration(seconds: json['duration'])
            : toDuration(json['length']),
        album: album != null ? album['name'] : null,
        artist: artistName,
        artUri:
            Uri.parse(Thumbnail(Thumbnail.bestUrl(json["thumbnails"])).high),
        extras: {
          'url': json['url'] ?? url,
          'providerId': json['providerId'],
          'profileId': json['profileId'],
          'sourceId': json['sourceId'] ?? json['videoId'],
          'length': json['length'],
          'album': album,
          'artists': json['artists'],
          'date': json['date'],
          'year': json['year'],
          'podcastId': json['podcastId'],
          'podcastTitle': json['podcastTitle'],
          'resultType': json['resultType'],
          'isEpisode': json['isEpisode'] ?? false,
          'publishDate': json['publishDate'],
          'totalPlayTime': json['totalPlayTime'] ?? 0,
          'lastPlayed': json['lastPlayed'],
        });
  }

  static Duration? toDuration(String? time) {
    if (time == null) {
      return null;
    }

    int sec = 0;
    final splitted = time.split(":");
    if (splitted.length == 3) {
      sec += int.parse(splitted[0]) * 3600 +
          int.parse(splitted[1]) * 60 +
          int.parse(splitted[2]);
    } else if (splitted.length == 2) {
      sec += int.parse(splitted[0]) * 60 + int.parse(splitted[1]);
    } else if (splitted.length == 1) {
      sec += int.parse(splitted[0]);
    }
    return Duration(seconds: sec);
  }

  static Map<String, dynamic> toJson(MediaItem mediaItem) => {
        "videoId": mediaItem.id,
        "title": mediaItem.title,
        'providerId': mediaItem.extras?['providerId'],
        'profileId': mediaItem.extras?['profileId'],
        'sourceId': mediaItem.extras?['sourceId'] ?? mediaItem.id,
        'album': mediaItem.extras?['album'],
        'artists': mediaItem.extras?['artists'] ??
            (mediaItem.artist == null
                ? null
                : [
                    {'name': mediaItem.artist}
                  ]),
        'length': mediaItem.extras?['length'],
        'duration': mediaItem.duration?.inSeconds,
        'date': mediaItem.extras?['date'],
        'thumbnails': [
          {'url': mediaItem.artUri?.toString() ?? ''}
        ],
        'url': mediaItem.extras?['url'],
        'trackDetails': mediaItem.extras?['trackDetails'],
        'year': mediaItem.extras?['year'],
        'podcastId': mediaItem.extras?['podcastId'],
        'podcastTitle': mediaItem.extras?['podcastTitle'],
        'resultType': mediaItem.extras?['resultType'],
        'isEpisode': mediaItem.extras?['isEpisode'] ?? false,
        'publishDate': mediaItem.extras?['publishDate'],
        'totalPlayTime': mediaItem.extras?['totalPlayTime'] ?? 0,
        'lastPlayed': mediaItem.extras?['lastPlayed'],
      };
}
