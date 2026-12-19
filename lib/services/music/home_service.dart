import 'package:audio_service/audio_service.dart';
import 'package:estrella_music/services/system/nav_parser.dart';
import 'package:estrella_music/services/system/continuations.dart';
import 'package:estrella_music/services/music/music_service.dart';

class HomeService {
  final MusicServices _musicServices;

  HomeService(this._musicServices);

  Future<dynamic> getHome({int limit = 4}) async {
    final data = Map.from(_musicServices.context);
    data["browseId"] = "FEmusic_home";
    final response = await _musicServices.sendRequest("browse", data);
    final results = nav(response.data, single_column_tab + section_list);
    final home = results is List ? [...parseMixedContent(results)] : <Map<String, dynamic>>[];

    final sectionList =
        nav(response.data, single_column_tab + ['sectionListRenderer']);
    // A continuation is optional. Keep the first page on a timeout or
    // schema change and never walk an unbounded chain for the home screen.
    if (sectionList is Map && sectionList['continuations'] is List) {
      final hasSongs = home.any((section) =>
          (section['contents'] as List?)?.whereType<MediaItem>().isNotEmpty == true);
      final token = nav(sectionList, [
        'continuations', 0, 'nextContinuationData', 'continuation'
      ]);
      if (limit > 0 && (!hasSongs || home.length < limit) &&
          token is String && token.isNotEmpty) {
        try {
          final next = await _musicServices.sendRequest('browse', data,
              additionalParams: getContinuationString(token));
          final rows = nav(next.data, [
            'continuationContents', 'sectionListContinuation', 'contents'
          ]);
          if (rows is List) home.addAll(parseMixedContent(rows));
        } catch (_) {
          if (home.isEmpty) rethrow;
        }
      }
    }

    return home;
  }

  Future<List<Map<String, dynamic>>> getCharts(String catogory,
      {String? countryCode}) async {
    final List<Map<String, dynamic>> charts = [];
    final data = Map.from(_musicServices.context);

    data['browseId'] = 'FEmusic_charts';
    data['context']['client']["hl"] = 'en';
    if (countryCode != null) {
      data['formData'] = {
        'selectedValues': [countryCode]
      };
    }
    final response = (await _musicServices.sendRequest('browse', data)).data;
    final results = nav(response, single_column_tab + section_list);
    results.removeAt(0);
    for (dynamic result in results) {
      if (nav(result, [
            "musicCarouselShelfRenderer",
            "header",
            "musicCarouselShelfBasicHeaderRenderer",
            ...title_text
          ]) ==
          "Video charts") {
        for (dynamic item in result['musicCarouselShelfRenderer']['contents']) {
          final chartItem =
              await getChartItems(parseChartsItemBrowseId(item), catogory);
          charts.add(chartItem);
        }
      } else {
        continue;
      }
    }

    return charts;
  }

  Future<Map<String, dynamic>> getChartItems(
      Map<String, dynamic> item, String catogory) async {
    final catString = catogory == "TMV" ? "Top Music Videos" : "Trending";
    if ((item['title'])!.contains(catString)) {
      final songs = (await _musicServices.getPlaylistOrAlbumSongs(
          playlistId: item['browseId']))['tracks'];
      final limitedSongs = songs.length > 24 ? songs.sublist(0, 24) : songs;
      return {'title': item['title'], 'contents': limitedSongs};
    }
    return {'title': item['title'], 'contents': []};
  }

  Future<dynamic> home() async {
    final data = Map.from(_musicServices.context);
    data["browseId"] = "FEmusic_home";
    final response = await _musicServices.sendRequest("browse", data);
    final results = nav(response.data, single_column_tab + section_list) ?? [];
    return parseMixedContent(results);
  }

  Future<dynamic> explore({int limit = 4}) async {
    final data = Map.from(_musicServices.context);
    data["browseId"] = "FEmusic_explore";
    final response = await _musicServices.sendRequest("browse", data);
    final results = nav(response.data, single_column_tab + section_list) ?? [];
    return parseMixedContent(results).take(limit).toList();
  }
}
