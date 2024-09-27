import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/user/user_dto.dart';

abstract class UserRepository {
  Future<Either<Failure, UserDto>> getUser(String userid);

  String getCurrentUserId();
  Future<Either<Failure, bool>> setCurrentUserId(String userid);
}