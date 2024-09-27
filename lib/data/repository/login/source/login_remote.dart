
import 'package:sell_products_flutter/domain/dto/login/login_dto.dart';
import 'package:sell_products_flutter/domain/dto/login/login_response_dto.dart';

abstract class LoginRemote {
    Future<LoginResponseDto> login(LoginDto loginDto);
}