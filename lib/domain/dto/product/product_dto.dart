import 'package:equatable/equatable.dart';

class ProductDto extends Equatable {
  final String? id;
  final String? title;
  final String? description;
  final String? price;
  final String? oldPrice;
  final String? imageUrl;
  final String? categoryId;
  final String? brandId;
  final String? brandName;
  final String? groupId;
  final String? status;
  final String? state;

  const ProductDto({
    this.id,
    this.title,
    this.description,
    this.price,
    this.oldPrice,
    this.imageUrl,
    this.categoryId,
    this.brandId,
    this.brandName,
    this.groupId,
    this.status,
    this.state
  }) ;

  @override
  List<Object?> get props => [id, title, description, price, oldPrice, imageUrl, categoryId, brandId, brandName, groupId, status, state];
}