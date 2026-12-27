import 'dart:io';

import 'package:eva_connector/eva_connector.dart';

void main(List<String> args) async {
  final configurator = Configurator.short();
  final (_, svcs, _) = configurator.loadConfig(
    File('/home/andrei/documents/ScadaProjects/remote.yaml').readAsStringSync(),
  );

  svcs.where((e) => e.command.contains('s7')).map((e) => e.toMap()).forEach(print);
}