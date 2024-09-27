import 'package:sell_products_flutter/domain/interactor/base/synchronous_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';

import 'package:sell_products_flutter/domain/repository/user/user_repository.dart';

class GetCurrentUserIdUseCase extends SinchronousUseCase<String, NoParams> {
  final UserRepository userRepository;

  GetCurrentUserIdUseCase({required this.userRepository});

  @override
  String call(params) {
    return userRepository.getCurrentUserId();
  }
}