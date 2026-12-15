import 'package:estrella_music/ui/screens/Artists/artist_credit_matcher.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final matcher = ArtistCreditMatcher('Yuri');
  test('favoritos por nombre completo y colaboraciones', () {
    bool matches(List<String> names) => matcher.matches({
          'artists': names.map((name) => {'name': name}).toList(),
        });
    expect(matches(['Yuridia']), isFalse);
    expect(matches(['Mijares', 'Yuridia']), isFalse);
    expect(matches([' YURI ']), isTrue);
    expect(matches(['Mijares', 'Yuri']), isTrue);
    expect(matches(['Yuri y Mijares']), isTrue);
    expect(matches(['Yuri Gagarin']), isFalse);
  });

  test('descargas con créditos anidados o texto', () {
    expect(matcher.matches({'artist': 'Yuridia'}), isFalse);
    expect(matcher.matches({'artist': 'Mijares feat. Yuri'}), isTrue);
    expect(
        matcher.matches({
          'extras': {
            'artists': [
              {'name': 'Yuri'}
            ],
          },
        }),
        isTrue);
  });
}
