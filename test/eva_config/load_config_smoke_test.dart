import 'dart:io';

import 'package:eva_connector/eva_connector.dart';
import 'package:test/test.dart';

void main() {
  const path = '/home/andrei/downloads/eva_progect/build/back-config.yaml';
  final hasBackConfig = File(path).existsSync();

  test('Configurator.loadConfig reads back-config without extra', () {
    final yaml = File(path).readAsStringSync();
    final (_, _, upload) = Configurator.short().loadConfig(yaml);
    expect(upload, isNotNull);
  }, skip: hasBackConfig ? false : 'back-config.yaml not found');
}