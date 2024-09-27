import 'package:equatable/equatable.dart';
import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';

abstract class CartEvent extends Equatable{}

class CartEventGetOrder implements CartEvent {

  CartEventGetOrder();

  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}


class CartEventChangeCart implements CartEvent {

final OrderDto dto;

  CartEventChangeCart({required this.dto});

  @override
  List<Object?> get props => [dto];

  @override
  bool? get stringify => false;
}