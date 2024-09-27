import 'package:equatable/equatable.dart';
import 'package:sell_products_flutter/domain/dto/order/order_item_dto.dart';

class OrderDto extends Equatable {
  final String? id;
  final String? userId;
  final String? description;
  final String? totalPrice;
  final String? orderDate;
  final List<OrderItemDto>? listOrderItems;
  final String? status;

  const OrderDto({
    this.id,
    this.userId,
    this.description,
    this.totalPrice,
    this.orderDate,
    this.listOrderItems,
    this.status
  }) ;

  @override
  List<Object?> get props => [id, userId, description, totalPrice, orderDate, listOrderItems, status];
}