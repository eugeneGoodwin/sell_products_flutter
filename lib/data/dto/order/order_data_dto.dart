import 'package:equatable/equatable.dart';
import 'package:sell_products_flutter/data/common/serializable.dart';

import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';
import 'package:sell_products_flutter/data/dto/order/order_item_data_dto.dart';

class OrderDataDto extends Equatable implements Serializable {
  final String? id;
  final String? userId;
  final String? description;
  final String? totalPrice;
  final String? orderDate;
  final List<OrderItemDataDto>? listOrderItems;
  final String? status;

  const OrderDataDto({
    this.id,
    this.userId,
    this.description,
    this.totalPrice,
    this.orderDate,
    this.listOrderItems,
    this.status
  }) ;

  factory OrderDataDto.fromJson(Map<String, dynamic> json) {
    return OrderDataDto(
      id: json["id"], 
      userId: json["user_id"],
      description: json["description"], 
      totalPrice: json["total_price"], 
      orderDate: json["order_date"], 
      listOrderItems: (json["order_items"] as List<dynamic>).map((i) => OrderItemDataDto.fromJson(i)).toList(),
      status: json["status"], );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      "id" : this.id,
      "user_id": this.userId,
      "description" : this.description,
      "total_price" : this.totalPrice,
      "order_date" : this.orderDate,
      "order_items" : this.listOrderItems?.map((item) => item.toJson()).toList(),
      "status" : this.status
    };
  }

  factory OrderDataDto.fromDto(OrderDto dto) {
    return OrderDataDto(
      id: dto.id, 
      userId: dto.userId,
      description: dto.description, 
      totalPrice: dto.totalPrice, 
      orderDate: dto.orderDate, 
      listOrderItems: dto.listOrderItems?.map((i) => OrderItemDataDto.fromDto(i)).toList(),
      status: dto.status);
  }

  OrderDto toDto() {
    return OrderDto(
      id: id, 
      userId: userId, 
      description: description, 
      totalPrice: totalPrice, 
      orderDate: orderDate, 
      listOrderItems: listOrderItems?.map((item) => item.toDto()).toList(), 
      status: status);
  }

  @override
  List<Object?> get props => [id, userId, description, totalPrice, orderDate, listOrderItems, status];
}