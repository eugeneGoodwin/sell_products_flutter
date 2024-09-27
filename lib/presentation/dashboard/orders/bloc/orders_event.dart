import 'package:equatable/equatable.dart';

abstract class OrdersEvent extends Equatable{}

class OrdersEventGetOrders implements OrdersEvent {

  OrdersEventGetOrders();

  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}