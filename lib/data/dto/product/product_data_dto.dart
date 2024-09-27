import 'package:equatable/equatable.dart';

import 'package:sell_products_flutter/data/common/serializable.dart';
import 'package:sell_products_flutter/domain/dto/product/product_dto.dart';

class ProductDataDto extends Equatable implements Serializable {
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

  const ProductDataDto({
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

  factory ProductDataDto.fromJson(Map<String, dynamic> json) {
    return ProductDataDto(id: json["id"], 
    title: json["title"], 
    description: json["description"],
    price: json["price"], 
    oldPrice: json["old_price"], 
    imageUrl: json["img_url"], 
    categoryId: json["category_id"], 
    brandId: json["brand_id"], 
    brandName: json["brand_name"], 
    groupId: json["group_id"], 
    status: json["status"], 
    state: json["state"]);
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      "id" : this.id,
      "title": this.title,
      "description": this.description,
      "price": this.price,
      "old_price": this.oldPrice,
      "img_url": this.imageUrl,
      "category_id": this.categoryId,
      "brand_id": this.brandId,
      "brand_name": this.brandName,
      "group_id": this.groupId,
      "status": this.status,
      "state": this.state
    };
  }

  ProductDto toDto() {
      return ProductDto(id: id, title: title, description: description, price: price, imageUrl: imageUrl, categoryId: categoryId, brandId: brandId, brandName: brandName, groupId: groupId, status: status, state: state);
  }

  @override
  List<Object?> get props => [id, title, description, price, oldPrice, imageUrl, categoryId, brandId, brandName, groupId, status, state];
}