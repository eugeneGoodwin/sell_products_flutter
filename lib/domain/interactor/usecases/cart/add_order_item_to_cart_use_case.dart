import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/dto/order/order_item_dto.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/repository/cart/cart_repository.dart';

class AddOrderItemToCartUseCase extends UseCase<bool, OrderItemDto> {
  final CartRepository cartRepository;

  AddOrderItemToCartUseCase({required this.cartRepository});

  @override
  Future<Either<Failure, bool>> call(params) {
    return cartRepository.addOrderItemToCart(params);
  }
}