import 'package:dio/dio.dart';

import 'package:sell_products_flutter/data/repository/login/source/login_remote.dart';
import 'package:sell_products_flutter/data/dto/login/login_data_dto.dart';
import 'package:sell_products_flutter/data/dto/login/login_response_data_dto.dart';
import 'package:sell_products_flutter/domain/common/error/exceptions.dart';
import 'package:sell_products_flutter/domain/dto/login/login_dto.dart';
import 'package:sell_products_flutter/domain/dto/login/login_response_dto.dart';

class LoginRemoteImpl implements LoginRemote {
  final Dio dio;

  LoginRemoteImpl({required this.dio});

  @override
  Future<LoginResponseDto> login(LoginDto loginDto) async {
    try{
      var loginDataDto = LoginDataDto(username: loginDto.username, password: loginDto.password);
      final response = await dio.post("auth/login", data: loginDataDto.toJson());
      var converted = LoginResponseDataDto.fromJson(response.data);
      if(response.statusCode == 200){
        return LoginResponseDto(
          token: converted.token!, 
          refreshToken: converted.refreshToken!
        );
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