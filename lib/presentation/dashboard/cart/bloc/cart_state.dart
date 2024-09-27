import 'package:equatable/equatable.dart';
import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';

abstract class CartState extends Equatable {}

class CartStateInit implements CartState{
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class CartStateLoading implements CartState {
  final bool isLoading;

  CartStateLoading({required this.isLoading});
  
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class CartStateSuccess implements CartState {
  final OrderDto order;

  CartStateSuccess({required this.order});

  @override
  List<Object?> get props => [order];

  @override
  bool? get stringify => false;
}

class CartStateError implements CartState {
  final String message;

  CartStateError({required this.message});
  
  @override
  List<Object?> get props => [message];

  @override
  bool? get stringify => false;
}

class CartStateEmpty implements CartState {

  CartStateEmpty();
  
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}