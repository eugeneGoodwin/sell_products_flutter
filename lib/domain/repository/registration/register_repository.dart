import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/registration/register_dto.dart';
import 'package:sell_products_flutter/domain/dto/registration/register_response_dto.dart';


abstract class RegisterRepository {
  Future<Either<Failure, RegisterResponseDto>> register(
      RegisterDto registerDto);
}