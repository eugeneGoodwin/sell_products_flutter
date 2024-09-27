import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';
import 'package:sell_products_flutter/data/datasources/local/app_database.dart';
import 'package:sell_products_flutter/domain/repository/cart/cart_repository.dart';
import 'package:sell_products_flutter/data/datasources/common/shared_preferrence_provider.dart';
import 'package:sell_products_flutter/domain/dto/order/order_item_dto.dart';
import 'package:sell_products_flutter/data/datasources/local/dto/order_floor_entity.dart';
import 'package:sell_products_flutter/data/datasources/local/dto/order_item_floor_entity.dart';
import 'package:sell_products_flutter/domain/entity/order/order_entity.dart';

class CartRepositoryImpl implements CartRepository {
  final AppDatabase appDatabase;
  final SharedPreferenceProvider prefsProvider;

  CartRepositoryImpl({ required this.appDatabase, required this.prefsProvider });

  @override
  Future<Either<Failure, OrderDto>> getCart() async {
    var orderId = prefsProvider.getOrderId();
    if(orderId.isNotEmpty){
        var orderEntity = await appDatabase.orderDao.getByOrderId(orderId);
        var listOrderItemEntity = await appDatabase.ordeItemrDao.getAllByOrderId(orderId);
        if(orderEntity != null) {
          var cart = orderEntity.toDto(listOrderItemEntity);
          return Right(cart);
        } else {
          return Left(CartEmptyError("error"));
        }
    } else {
      return Left(CartEmptyError("error"));
    }
  }

  @override
  Future<Either<Failure, bool>> isCartExist() async {
    var orderId = prefsProvider.getOrderId();
    if(orderId.isNotEmpty){
      return const Right(true);
    } else {
      return const Right(false);
    }
  }
  
  @override
  Future<Either<Failure, bool>> createCart(OrderDto orderDto) async {
    prefsProvider.saveOrderId(orderDto.id ?? '');
    var entity = OrderFloorEntity.fromDto(orderDto);
    var entityItemList = orderDto.listOrderItems?.map( (item) => OrderItemFloorEntity.fromDto(orderDto.id ?? "", item)).toList();
    await appDatabase.orderDao.insertOrder(entity);
    entityItemList?.forEach((item) => appDatabase.ordeItemrDao.insertOrderItem(item));
    return const Right(true);
  } 

  @override
  Future<Either<Failure, bool>> addOrderItemToCart(OrderItemDto orderItemDto) async {
    var orderId = prefsProvider.getOrderId();
    if(orderId.isNotEmpty){
      var entityItem = OrderItemFloorEntity.fromDto(orderId, orderItemDto);
      await appDatabase.ordeItemrDao.insertOrderItem(entityItem);
      var orderEntity = await appDatabase.orderDao.getByOrderId(orderId);
        var listOrderItemEntity = await appDatabase.ordeItemrDao.getAllByOrderId(orderId);
        if(orderEntity != null) {
          var orderDto = orderEntity.toDto(listOrderItemEntity);
          var entity = OrderEntity.fromDto(orderDto);
          entity.totalPrice;
          var orderFloorEntity = OrderFloorEntity.fromDto(entity.toDto());
          await appDatabase.orderDao.updatetOrder(orderFloorEntity);
          return const Right(true);
        } else {
          return Left(CartEmptyError("error"));
        }
    } else {
      return Left(CartEmptyError("error"));
    }
  }
}