import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';
import 'package:sell_products_flutter/domain/repository/order/order_repository.dart';

class SendOrderUseCase extends UseCase<bool, OrderDto> {
  final OrderRepository orderRepository;

  SendOrderUseCase({required this.orderRepository});

  @override
  Future<Either<Failure, bool>> call(params) {
    return orderRepository.sendOrder(params);
  }
}