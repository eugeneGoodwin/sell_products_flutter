import 'package:equatable/equatable.dart';
import 'package:sell_products_flutter/domain/dto/order/order_item_dto.dart';

abstract class CatalogEvent extends Equatable{}

class CatalogEventGetProducts implements CatalogEvent {

  CatalogEventGetProducts();

  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class CatalogEventAddCart implements CatalogEvent {
  final OrderItemDto item;

  CatalogEventAddCart({required this.item});

  @override
  List<Object?> get props => [item];

  @override
  bool? get stringify => false;
}