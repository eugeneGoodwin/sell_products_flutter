import 'package:sell_products_flutter/domain/dto/order/order_item_dto.dart';

class OrderItemEntity {
  late int productId;
  late String productDescription;
  late String productImageUrl;
  late int quantity;
  late String price;

  String get totalPrice => (int.parse(price)*quantity).toString();


  OrderItemEntity({required this.productId, required this.productDescription, required this.productImageUrl, required this.quantity, required this.price});

  OrderItemDto toDto() {
      return OrderItemDto(productId: productId.toString(), 
      productDescription: productDescription, 
      productImageUrl: productImageUrl, 
      quantity: quantity.toString(),
      price: price,
      totalPrice: totalPrice);
  }

  factory OrderItemEntity.fromDto(OrderItemDto dto) {
      return OrderItemEntity(
      productId: int.parse(dto.productId ?? "0"), 
      productDescription: dto.productDescription ?? "", 
      productImageUrl: dto.productImageUrl ?? "", 
      quantity: int.parse(dto.quantity ?? "0"),
      price: dto.price ?? "");
  }
}