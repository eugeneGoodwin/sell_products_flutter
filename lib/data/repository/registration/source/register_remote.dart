import 'package:sell_products_flutter/domain/dto/registration/register_dto.dart';
import 'package:sell_products_flutter/domain/dto/registration/register_response_dto.dart';

abstract class RegisterRemote {
    Future<RegisterResponseDto> register(RegisterDto registerDto);
}