import 'package:floor/floor.dart';
import 'package:sell_products_flutter/data/datasources/local/dto/order_item_floor_entity.dart';

@dao
abstract class OrderItemDao {
  @Query('SELECT * FROM order_item')
  Future<List<OrderItemFloorEntity>> getAllOrderItems();

  @Query('SELECT * FROM order_item WHERE id = :id')
  Future<OrderItemFloorEntity?> getById(int id);

  @Query('SELECT * FROM order_item WHERE orderId = :id')
  Future<List<OrderItemFloorEntity>> getAllByOrderId(String id);

  @insert
  Future<void> insertOrderItem(OrderItemFloorEntity item);
}