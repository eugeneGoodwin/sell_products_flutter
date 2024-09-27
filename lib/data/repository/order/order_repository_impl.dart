import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';
import 'package:sell_products_flutter/domain/repository/order/order_repository.dart';
import 'package:sell_products_flutter/data/repository/order/source/order_remote.dart';
import 'package:sell_products_flutter/data/datasources/common/shared_preferrence_provider.dart';
import 'package:sell_products_flutter/domain/common/error/exceptions.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemote orderRemote;
  final SharedPreferenceProvider prefsProvider;

  OrderRepositoryImpl({ required this.orderRemote, required this.prefsProvider });

  @override
  Future<Either<Failure, List<OrderDto>>> getOrders() async {
    try{
      var token = prefsProvider.getToken();
      var result = await orderRemote.getOrders(token);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } on Exception catch(e){
      return Left(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> sendOrder(OrderDto order) async {
    try{
      var token = prefsProvider.getToken();
      var result = await orderRemote.sendOrder(token, order);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } on Exception catch(e){
      return Left(NetworkFailure(e.toString()));
    }
  }
}