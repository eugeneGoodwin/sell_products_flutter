import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import '../../dto/login/login_dto.dart';
import '../../dto/login/login_response_dto.dart';


abstract class LoginRepository {
  Future<Either<Failure, LoginResponseDto>> login(
      LoginDto loginDto);
}