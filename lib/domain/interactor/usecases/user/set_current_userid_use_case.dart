import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';

import 'package:sell_products_flutter/domain/repository/user/user_repository.dart';

class SetCurrentUserIdUseCase extends UseCase<bool, String> {
  final UserRepository userRepository;

  SetCurrentUserIdUseCase({required this.userRepository});

  @override
  Future<Either<Failure, bool>> call(String params) {
    return userRepository.setCurrentUserId(params);
  }
}