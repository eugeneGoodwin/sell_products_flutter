import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/user/user_dto.dart';
import 'package:sell_products_flutter/domain/repository/user/user_repository.dart';

class GetUserUseCase extends UseCase<UserDto, String> {
  final UserRepository userRepository;

  GetUserUseCase({required this.userRepository});

  @override
  Future<Either<Failure, UserDto>> call(params) {
    return userRepository.getUser(params);
  }
}