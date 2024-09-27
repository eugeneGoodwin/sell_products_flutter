import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';

abstract class OrderRepository {
  Future<Either<Failure, List<OrderDto>>> getOrders();
  Future<Either<Failure, bool>> sendOrder(OrderDto order);
}