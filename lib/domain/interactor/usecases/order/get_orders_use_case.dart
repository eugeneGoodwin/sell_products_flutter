import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';
import 'package:sell_products_flutter/domain/repository/order/order_repository.dart';

class GetOrdersUseCase extends UseCase<List<OrderDto>, NoParams> {
  final OrderRepository orderRepository;

  GetOrdersUseCase({required this.orderRepository});

  @override
  Future<Either<Failure, List<OrderDto>>> call(params) {
    return orderRepository.getOrders();
  }
}