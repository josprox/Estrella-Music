import 'package:audio_service/audio_service.dart';
import 'package:estrella_music/services/system/nav_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Home API episode parsing', () {
    test('parseMultiRowEpisode extracts podcast from secondTitle when podcast arg is omitted', () {
      final renderer = <String, dynamic>{
        'title': {
          'runs': [
            {'text': 'Los MISTERIOS más grandes'}
          ]
        },
        'secondTitle': {
          'runs': [
            {
              'text': 'Podcast Misterios',
              'navigationEndpoint': {
                'browseEndpoint': {
                  'browseId': 'MPSPPL123',
                  'browseEndpointContextSupportedConfigs': {
                    'browseEndpointContextMusicConfig': {
                      'pageType': 'MUSIC_PAGE_TYPE_PODCAST_SHOW_DETAIL_PAGE',
                    }
                  }
                }
              }
            }
          ]
        },
        'subtitle': {
          'runs': [
            {'text': '10 dic'},
            {'text': ' • '},
            {'text': '42:15'},
          ]
        },
        'onTap': {
          'watchEndpoint': {'videoId': 'ep_001'}
        },
        'thumbnail': {
          'musicThumbnailRenderer': {
            'thumbnail': {
              'thumbnails': [
                {'url': 'https://example.com/thumb.jpg'}
              ]
            }
          }
        },
      };

      final item = parseMultiRowEpisode(renderer);
      expect(item, isNotNull);
      expect(item!.id, 'ep_001');
      expect(item.title, 'Los MISTERIOS más grandes');
      expect(item.artist, 'Podcast Misterios');
      expect(item.extras?['podcastTitle'], 'Podcast Misterios');
      expect(item.extras?['podcastId'], 'MPSPPL123');
      expect(item.extras?['publishDate'], '10 dic');
      expect(item.extras?['length'], '42:15');
    });

    test('parseMultiRowEpisode extracts podcast from subtitle runs when secondTitle is absent', () {
      final renderer = <String, dynamic>{
        'title': {
          'runs': [
            {'text': 'LA PENSIÓN #155'}
          ]
        },
        'subtitle': {
          'runs': [
            {'text': '12 dic'},
            {'text': ' • '},
            {
              'text': 'La Pensión Podcast',
              'navigationEndpoint': {
                'browseEndpoint': {
                  'browseId': 'MPSPPL999',
                  'browseEndpointContextSupportedConfigs': {
                    'browseEndpointContextMusicConfig': {
                      'pageType': 'MUSIC_PAGE_TYPE_PODCAST_SHOW_DETAIL_PAGE',
                    }
                  }
                }
              }
            },
            {'text': ' • '},
            {'text': '58:10'},
          ]
        },
        'onTap': {
          'watchEndpoint': {'videoId': 'ep_002'}
        },
        'thumbnail': {
          'musicThumbnailRenderer': {
            'thumbnail': {
              'thumbnails': [
                {'url': 'https://example.com/thumb2.jpg'}
              ]
            }
          }
        },
      };

      final item = parseMultiRowEpisode(renderer);
      expect(item, isNotNull);
      expect(item!.artist, 'La Pensión Podcast');
      expect(item.extras?['podcastId'], 'MPSPPL999');
      expect(item.extras?['publishDate'], '12 dic');
      expect(item.extras?['length'], '58:10');
    });

    test('parseMixedContent with Popular episodes never produces literal null artist', () {
      final rows = <dynamic>[
        {
          'musicCarouselShelfRenderer': {
            'header': {
              'musicCarouselShelfBasicHeaderRenderer': {
                'title': {
                  'runs': [
                    {'text': 'Popular episodes'}
                  ]
                }
              }
            },
            'contents': [
              {
                'musicMultiRowListItemRenderer': {
                  'title': {
                    'runs': [
                      {'text': 'MISA DE HOY'}
                    ]
                  },
                  'subtitle': {
                    'runs': [
                      {'text': 'Hoy'},
                      {'text': ' • '},
                      {'text': '31:00'},
                    ]
                  },
                  'onTap': {
                    'watchEndpoint': {'videoId': 'ep_003'}
                  },
                  'thumbnail': {
                    'musicThumbnailRenderer': {
                      'thumbnail': {
                        'thumbnails': [
                          {'url': 'https://example.com/thumb3.jpg'}
                        ]
                      }
                    }
                  },
                }
              }
            ]
          }
        }
      ];

      final sections = parseMixedContent(rows);
      expect(sections, hasLength(1));
      final contents = sections.first['contents'] as List;
      expect(contents, hasLength(1));
      final item = contents.first as MediaItem;
      // Artist may be null or fallback, but never the literal string "null"
      expect(item.artist, isNot('null'));
      expect(item.extras?['publishDate'], 'Hoy');
      expect(item.extras?['length'], '31:00');
    });
  });
}
