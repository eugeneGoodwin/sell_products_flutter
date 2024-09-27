import 'package:dio/dio.dart';

import 'package:sell_products_flutter/data/repository/user/source/user_remote.dart';
import 'package:sell_products_flutter/data/dto/user/user_data_dto.dart';
import 'package:sell_products_flutter/domain/common/error/exceptions.dart';
import 'package:sell_products_flutter/domain/dto/user/user_dto.dart';

class UserRemoteImpl implements UserRemote {
  final Dio dio;

  UserRemoteImpl({required this.dio});

  @override
  Future<UserDto> getUser(String token, String userId) async {
    try{
      var basicAuth = "Bearer $token";
      final response = await dio.get("api/user", data: userId, options: Options(headers: {"authorization": basicAuth}));
      var converted = UserDataDto.fromJson(response.data);
      if(response.statusCode == 200){
        return converted.toDto();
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