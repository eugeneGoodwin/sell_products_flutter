import 'package:equatable/equatable.dart';
import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';

abstract class OrdersState extends Equatable {}

class OrdersStateInit implements OrdersState{
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class OrdersStateLoading implements OrdersState {
  final bool isLoading;

  OrdersStateLoading({required this.isLoading});
  
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class OrdersStateSuccess implements OrdersState {
  final List<OrderDto> orders;

  OrdersStateSuccess({required this.orders});

  @override
  List<Object?> get props => [orders];

  @override
  bool? get stringify => false;
}

class OrdersStateError implements OrdersState {
  final String message;

  OrdersStateError({required this.message});
  
  @override
  List<Object?> get props => [message];

  @override
  bool? get stringify => false;
}