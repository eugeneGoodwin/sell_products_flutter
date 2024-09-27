import 'package:equatable/equatable.dart';

import 'package:sell_products_flutter/domain/dto/order/order_item_dto.dart';

class OrderItemDataDto extends Equatable {
  final String? productId;
  final String? productDescription;
  final String? productImageUrl;
  final String? quantity;
  final String? price;
  final String? totalPrice;

  const OrderItemDataDto({
    this.productId,
    this.productDescription,
    this.productImageUrl,
    this.quantity,
    this.price,
    this.totalPrice
  }) ;

  factory OrderItemDataDto.fromJson(Map<String, dynamic> json) {
    return OrderItemDataDto(
      productId: json["product_id"], 
      productDescription: json["product_description"],
      productImageUrl: json["product_image_url"], 
      quantity: json["quantity"], 
      price: json["price"], 
      totalPrice: json["total_price"], );
  }

  Map<String, dynamic> toJson() {
    return {
      "product_id" : this.productId,
      "product_description": this.productDescription,
      "product_image_url" : this.productImageUrl,
      "quantity" : this.quantity,
      "price" : this.price,
      "total_price" : this.totalPrice,
    };
  }

  factory OrderItemDataDto.fromDto(OrderItemDto dto) {
    return OrderItemDataDto(
      productId: dto.productId, 
      productDescription: dto.productDescription,
      productImageUrl: dto.productImageUrl, 
      quantity: dto.quantity, 
      price: dto.price, 
      totalPrice: dto.totalPrice);
  }

  OrderItemDto toDto() {
    return OrderItemDto(
      productId: productId, 
      productDescription: productDescription, 
      productImageUrl: productImageUrl, 
      quantity: quantity, 
      price: price, 
      totalPrice: totalPrice);
  }

  @override
  List<Object?> get props => [productId, productDescription, productImageUrl, quantity, price, totalPrice];
}