import 'package:eva_connector/eva_connector.dart';
import 'package:eva_connector/src/eva-config/other/upload_handler.dart';
import 'package:eva_connector/src/eva-config/other/upload_item.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

void main() {
  group('UploadHandler', () {
    test('parseFiles reads upload entries from loadYaml map', () {
      const yaml = '''
version: 4
content:
  - node: ".local"
    upload:
      - text: "print('x')"
        target: "xc/py/foo.py"
''';

      final map = loadYaml(yaml);
      final files = UploadHandler().parseFiles(map as Map);

      expect(files, isNotNull);
      expect(files, hasLength(1));
      final file = files!.single;
      expect(file, isA<UploadItemText>());
      expect(file.target, 'xc/py/foo.py');
      expect(file.secondory, "print('x')");
    });
  });
}