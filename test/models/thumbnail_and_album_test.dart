import 'package:estrella_music/models/album.dart';
import 'package:estrella_music/models/media_item_builder.dart';
import 'package:estrella_music/models/thumbnail.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Thumbnail selection & resolution', () {
    test('Thumbnail.bestUrl picks highest resolution entry by width*height', () {
      final thumbs = [
        {'url': 'https://yt3.ggpht.com/img=w60-h60-p-k-no-nu', 'width': 60, 'height': 60},
        {'url': 'https://yt3.ggpht.com/img=w226-h226-p-k-no-nu', 'width': 226, 'height': 226},
        {'url': 'https://yt3.ggpht.com/img=w544-h544-p-k-no-nu', 'width': 544, 'height': 544},
      ];

      expect(
        Thumbnail.bestUrl(thumbs),
        'https://yt3.ggpht.com/img=w544-h544-p-k-no-nu',
      );
    });

    test('Thumbnail.bestUrl falls back to last entry when dimensions are omitted', () {
      final thumbs = [
        {'url': 'https://example.com/small.jpg'},
        {'url': 'https://example.com/large.jpg'},
      ];

      expect(Thumbnail.bestUrl(thumbs), 'https://example.com/large.jpg');
    });

    test('Thumbnail.sizewith upgrades =w...-h... URLs without -rj', () {
      final thumb = Thumbnail('https://yt3.ggpht.com/abc=w120-h120-p-k-no-nu');
      expect(
        thumb.sizewith(1000),
        'https://yt3.ggpht.com/abc=w1000-h1000-p-k-no-nu',
      );
    });

    test('Album.fromJson selects best podcast thumbnail instead of index 0', () {
      final album = Album.fromJson({
        'title': 'La Cotorrisa - Episodios',
        'browseId': 'MPSP123',
        'isPodcast': true,
        'thumbnails': [
          {'url': 'https://yt3.ggpht.com/pod=w60-h60-p-k-no-nu', 'width': 60, 'height': 60},
          {'url': 'https://yt3.ggpht.com/pod=w544-h544-p-k-no-nu', 'width': 544, 'height': 544},
        ],
      });

      expect(
        album.thumbnailUrl,
        'https://yt3.ggpht.com/pod=w400-h400-p-k-no-nu',
      );
      expect(
        Thumbnail(album.thumbnailUrl).sizewith(1000),
        'https://yt3.ggpht.com/pod=w1000-h1000-p-k-no-nu',
      );
    });

    test('MediaItemBuilder.fromJson selects best thumbnail instead of index 0', () {
      final item = MediaItemBuilder.fromJson({
        'videoId': 'vid1',
        'title': 'Episodio 403',
        'thumbnails': [
          {'url': 'https://i.ytimg.com/vi/vid1/mqdefault.jpg', 'width': 320, 'height': 180},
          {'url': 'https://i.ytimg.com/vi/vid1/sddefault.jpg', 'width': 640, 'height': 480},
        ],
      });

      expect(item.artUri.toString(), 'https://i.ytimg.com/vi/vid1/sddefault.jpg');
    });
  });
}
