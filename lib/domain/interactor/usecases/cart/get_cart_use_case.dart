import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';
import 'package:sell_products_flutter/domain/repository/cart/cart_repository.dart';

class GetCartUseCase extends UseCase<OrderDto, NoParams> {
  final CartRepository cartRepository;

  GetCartUseCase({required this.cartRepository});

  @override
  Future<Either<Failure, OrderDto>> call(params) {
    return cartRepository.getCart();
  }
}