import 'package:dio/dio.dart';

import 'package:sell_products_flutter/data/repository/order/source/order_remote.dart';
import 'package:sell_products_flutter/data/dto/order/order_data_dto.dart';
import 'package:sell_products_flutter/domain/common/error/exceptions.dart';
import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';

class OrderRemoteImpl implements OrderRemote {
  final Dio dio;

  OrderRemoteImpl({required this.dio});

  @override
  Future<List<OrderDto>> getOrders(String token) async {
    try{
      var basicAuth = "Bearer $token";
      final response = await dio.get("api/get-orders", options: Options(headers: {"authorization": basicAuth}));
      var converted = (response.data as List<dynamic>).map((i) => OrderDataDto.fromJson(i)).toList();
      if(response.statusCode == 200){
        return converted.map((order) => order.toDto()).toList();
      } else {
        throw ServerException();
      }
      
    } on DioException catch(e){
      print('$e is error');
      throw ServerException();
    } on Exception catch(e){
      print('$e is error');
      throw ServerException();
    }
  }

  @override
  Future<bool> sendOrder(String token, OrderDto orderDto) async {
    try{
      var basicAuth = "Bearer $token";
      var orderDataDto = OrderDataDto.fromDto(orderDto);
      final response = await dio.post("api/order", data: orderDataDto.toJson(), options: Options(headers: {"authorization": basicAuth}));
      if(response.statusCode == 200){
        return true;
      } else {
        throw ServerException();
      }
      
    } on DioException catch(e){
      print('$e is error');
      throw ServerException();
    } on Exception catch(e){
      print('$e is error');
      throw ServerException();
    }
  }
}