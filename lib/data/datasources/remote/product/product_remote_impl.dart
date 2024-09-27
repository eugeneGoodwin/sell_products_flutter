import 'package:dio/dio.dart';

import 'package:sell_products_flutter/data/repository/product/source/product_remote.dart';
import 'package:sell_products_flutter/data/dto/product/product_data_dto.dart';
import 'package:sell_products_flutter/domain/common/error/exceptions.dart';
import 'package:sell_products_flutter/domain/dto/product/product_dto.dart';

class ProductRemoteImpl implements ProductRemote {
  final Dio dio;

  ProductRemoteImpl({required this.dio});

  @override
  Future<List<ProductDto>> getProducts(String token) async {
    try{
      var basicAuth = "Bearer $token";
      final response = await dio.get("api/product", options: Options(headers: {"authorization": basicAuth}));
      var converted = (response.data as List<dynamic>).map((i) => ProductDataDto.fromJson(i)).toList();
      if(response.statusCode == 200){
        return converted.map((product) => product.toDto()).toList();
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