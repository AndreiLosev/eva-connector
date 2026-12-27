import 'package:eva_connector/src/eva-config/items/item_handler.dart';
import 'package:eva_connector/src/eva-config/svcs/svc_handler.dart';

abstract interface class CanDoConfiguration {
  ItemHandler get itemHandler;

  SvcHandler get svcHandler;
}