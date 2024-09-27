import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/repository/cart/cart_repository.dart';

class IsCartExistUseCase extends UseCase<bool, NoParams> {
  final CartRepository cartRepository;

  IsCartExistUseCase({required this.cartRepository});

  @override
  Future<Either<Failure, bool>> call(params) {
    return cartRepository.isCartExist();
  }
}