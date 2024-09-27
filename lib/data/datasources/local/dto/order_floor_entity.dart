import 'package:floor/floor.dart';
import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';
import 'package:sell_products_flutter/data/datasources/local/dto/order_item_floor_entity.dart';

@Entity(tableName: 'order_data')
class OrderFloorEntity {

  @PrimaryKey(autoGenerate: true)
  final int? id;

  final String orderId;

  final int userId;

  final String description;

  final String totalPrice;

  final String orderDate;

  final String status;

  OrderFloorEntity(this.id, this.orderId, this.userId, this.description, this.totalPrice, this.orderDate, this.status);

  OrderDto toDto(List<OrderItemFloorEntity> listOrderItems) {
      return OrderDto(id: orderId, 
      userId: userId.toString(), 
      description: description, 
      totalPrice: totalPrice, 
      orderDate: orderDate, 
      listOrderItems: listOrderItems.map((item) => item.toDto()).toList(), 
      status: status);
  }

factory OrderFloorEntity.fromDto(OrderDto dto) {
      return OrderFloorEntity(null,
      dto.id ?? "", 
      int.parse(dto.userId ?? ""), 
      dto.description ?? "", 
      dto.totalPrice ?? "", 
      dto.orderDate ?? "", 
      dto.status ?? "");
  }
}