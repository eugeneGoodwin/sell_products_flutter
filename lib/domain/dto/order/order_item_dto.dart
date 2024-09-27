import 'package:equatable/equatable.dart';

class OrderItemDto extends Equatable {
  final String? productId;
  final String? productDescription;
  final String? productImageUrl;
  final String? quantity;
  final String? price;
  final String? totalPrice;

  const OrderItemDto({
    this.productId,
    this.productDescription,
    this.productImageUrl,
    this.quantity,
    this.price,
    this.totalPrice
  }) ;

  @override
  List<Object?> get props => [productId, productDescription, productImageUrl, quantity, price, totalPrice];
}