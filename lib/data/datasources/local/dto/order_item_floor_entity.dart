import 'package:floor/floor.dart';
import 'package:sell_products_flutter/domain/dto/order/order_item_dto.dart';

@Entity(tableName: 'order_item')
class OrderItemFloorEntity {

  @PrimaryKey(autoGenerate: true)
  final int? id;

  final String orderId;

  final int productId;

  final String productDescription;

  final String productImageUrl;

  final int quantity;

  final String price;

  final String totalPrice;

  OrderItemFloorEntity(this.id, this.orderId, this.productId, this.productDescription, this.productImageUrl, this.quantity, this.price, this.totalPrice);

  OrderItemDto toDto() {
      return OrderItemDto(productId: productId.toString(), 
      productDescription: productDescription, 
      productImageUrl: productImageUrl, 
      quantity: quantity.toString(),
      price: price,
      totalPrice: totalPrice);
  }

  factory OrderItemFloorEntity.fromDto(String orderId, OrderItemDto dto) {
      return OrderItemFloorEntity(null,
      orderId,
      int.parse(dto.productId ?? ""), 
      dto.productDescription ?? "", 
      dto.productImageUrl ?? "", 
      int.parse(dto.quantity ?? ""), 
      dto.price ?? "", 
      dto.totalPrice ?? "");
  }
}