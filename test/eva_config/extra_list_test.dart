import 'package:eva_connector/src/eva-config/other/extra_item.dart';
import 'package:eva_connector/src/eva-config/other/extra_list.dart';
import 'package:test/test.dart';

void main() {
  group('ExtraList', () {
    test('toMap serializes deploy and undeploy hooks separately', () {
      final extra = ExtraList();
      extra.beforeDeploy.add(EvaExtraItem('deploy.before', null, false));
      extra.afterDeploy.add(EvaExtraItem('deploy.after', null, false));
      extra.beforeUndeploy.add(EvaExtraItem('undeploy.before', null, false));
      extra.afterUndeploy.add(EvaExtraItem('undeploy.after', null, false));

      final map = extra.toMap();

      expect(
        map['deploy']!['before']!.single['method'],
        'deploy.before',
      );
      expect(
        map['deploy']!['after']!.single['method'],
        'deploy.after',
      );
      expect(
        map['undeploy']!['before']!.single['method'],
        'undeploy.before',
      );
      expect(
        map['undeploy']!['after']!.single['method'],
        'undeploy.after',
      );
    });
  });
}