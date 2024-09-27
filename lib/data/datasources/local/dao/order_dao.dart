
import 'package:floor/floor.dart';
import 'package:sell_products_flutter/data/datasources/local/dto/order_floor_entity.dart';

@dao
abstract class OrderDao {
  @Query('SELECT * FROM order_data')
  Future<List<OrderFloorEntity>> getAllOrders();

  @Query('SELECT * FROM order_data WHERE id = :id')
  Future<OrderFloorEntity?> getById(int id);

  @Query('SELECT * FROM order_data WHERE orderId = :id')
  Future<OrderFloorEntity?> getByOrderId(String id);

  @insert
  Future<void> insertOrder(OrderFloorEntity order);

  @update
  Future<void> updatetOrder(OrderFloorEntity order);

  Future<void> insertOrUpdate(OrderFloorEntity item) async {
    var orderEntity = await getByOrderId(item.orderId);
    if (orderEntity == null) { insertOrder(item); }
    else { updatetOrder(item); }
  }
}