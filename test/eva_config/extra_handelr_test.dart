import 'package:eva_connector/src/eva-config/other/extra_handelr.dart';
import 'package:eva_connector/src/eva-config/other/extra_item.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

void main() {
  group('ExtraHandelr', () {
    test('parseConfig returns empty ExtraList when extra section is missing', () {
      const yaml = '''
version: 4
content:
  - node: ".local"
    items: []
    svcs: []
''';

      final map = loadYaml(yaml);
      final extra = ExtraHandelr().parseConfig(map as Map);

      expect(extra.beforeDeploy, isEmpty);
      expect(extra.afterDeploy, isEmpty);
      expect(extra.beforeUndeploy, isEmpty);
      expect(extra.afterUndeploy, isEmpty);
    });

    test('parseConfig reads deploy.after hooks when extra is present', () {
      const yaml = '''
version: 4
content:
  - node: ".local"
    extra:
      deploy:
        after:
          - method: deploy.after
            _pass: false
''';

      final map = loadYaml(yaml);
      final extra = ExtraHandelr().parseConfig(map as Map);

      expect(extra.afterDeploy, hasLength(1));
      expect(
        (extra.afterDeploy.single as EvaExtraItem).method,
        'deploy.after',
      );
      expect(extra.beforeDeploy, isEmpty);
    });
  });
}