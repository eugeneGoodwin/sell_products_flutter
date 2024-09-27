import 'package:dio/dio.dart';

import 'package:sell_products_flutter/data/repository/registration/source/register_remote.dart';
import 'package:sell_products_flutter/data/dto/registration/register_data_dto.dart';
import 'package:sell_products_flutter/data/dto/registration/register_response_data_dto.dart';
import 'package:sell_products_flutter/domain/common/error/exceptions.dart';
import 'package:sell_products_flutter/domain/dto/registration/register_dto.dart';
import 'package:sell_products_flutter/domain/dto/registration/register_response_dto.dart';

class RegisterRemoteImpl implements RegisterRemote {
  final Dio dio;

  RegisterRemoteImpl({required this.dio});

  @override
  Future<RegisterResponseDto> register(RegisterDto registerDto) async {
    try{
      var registerDataDto = RegisterDataDto(username: registerDto.username, email: registerDto.email, password: registerDto.password, confirmPassword: registerDto.confirmPassword);
      final response = await dio.post("auth/register", data: registerDataDto.toJson());
      var converted = RegisterResponseDataDto.fromJson(response.data);
      if(response.statusCode == 200){
        return RegisterResponseDto(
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