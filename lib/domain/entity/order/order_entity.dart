import 'package:uuid/uuid.dart';

import 'package:sell_products_flutter/domain/entity/order/order_item_entity.dart';
import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';

class OrderEntity {
  late String userId;
  late String description;
  late String orderDate;
  late String status;
  late String id = generateId();

  late List<OrderItemEntity> listOrderItems = [];

  String get totalPrice => listOrderItems.fold(0, (acc, next) => acc + int.parse(next.totalPrice)).toString();

  OrderEntity({required this.userId, required this.description, required this.orderDate, required this.status});

  OrderEntity.withOrderId({required this.userId, required this.description, required this.orderDate, required this.status, this.id = ""});

  void addOrderItem(OrderItemEntity itemEntity) {
    listOrderItems.add(itemEntity);
  }

  OrderDto toDto() {
      return OrderDto(id: id, 
      userId: userId, 
      description: description, 
      totalPrice: totalPrice, 
      orderDate: orderDate, 
      listOrderItems: listOrderItems.map((item) => item.toDto()).toList(), 
      status: status);
  }

  factory OrderEntity.fromDto(OrderDto dto) {
      var entity = OrderEntity.withOrderId(
      userId: dto.userId ?? "", 
      description: dto.description ?? "", 
      orderDate: dto.orderDate ?? "", 
      status: dto.status ?? "",
      id: dto.id ?? "");
      entity.listOrderItems = dto.listOrderItems?.map((item) => OrderItemEntity.fromDto(item)).toList() ?? [];
      return entity;
  }

  static String generateId() {
    var uuid = const Uuid();
    return uuid.v1();
  }
}