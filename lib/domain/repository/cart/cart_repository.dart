
import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';
import 'package:sell_products_flutter/domain/dto/order/order_item_dto.dart';

abstract class CartRepository {
  Future<Either<Failure, OrderDto>> getCart();

  Future<Either<Failure, bool>> createCart(OrderDto orderDto);
  Future<Either<Failure, bool>> addOrderItemToCart(OrderItemDto orderItemDto);
  Future<Either<Failure, bool>> isCartExist();
}