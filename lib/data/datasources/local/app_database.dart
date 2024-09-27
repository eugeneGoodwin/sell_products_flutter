import 'package:floor/floor.dart';
import 'package:sell_products_flutter/data/datasources/local/dao/order_dao.dart';
import 'package:sell_products_flutter/data/datasources/local/dao/order_item_dao.dart';
import 'package:sell_products_flutter/data/datasources/local/dto/order_floor_entity.dart';
import 'package:sell_products_flutter/data/datasources/local/dto/order_item_floor_entity.dart';

import 'package:sqflite/sqflite.dart' as sqflite;
import 'dart:async';
part 'app_database.g.dart';

@Database(version: 1, entities: [OrderFloorEntity, OrderItemFloorEntity])
abstract class AppDatabase extends FloorDatabase {
  OrderDao get orderDao;
  OrderItemDao get ordeItemrDao;
}