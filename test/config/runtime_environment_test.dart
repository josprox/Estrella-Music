import 'package:estrella_music/services/config/runtime_environment.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(dotenv.clean);

  test('uses the already initialized root environment without reloading it',
      () async {
    dotenv.loadFromString(
      envString: 'JOSSRED=https://identity.example\nDEBUG=false',
    );

    final configured = await RuntimeEnvironment.load();

    expect(configured, isTrue);
    expect(dotenv.env['JOSSRED'], 'https://identity.example');
    expect(RuntimeEnvironment.assetPath, '.env');
  });

  test('an initialized empty environment remains safe to read', () async {
    dotenv.loadFromString(envString: '', isOptional: true);

    final configured = await RuntimeEnvironment.load();

    expect(configured, isFalse);
    expect(dotenv.env, isEmpty);
  });
}
