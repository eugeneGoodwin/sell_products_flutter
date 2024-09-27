import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import '../../../dto/login/login_dto.dart';
import '../../../dto/login/login_response_dto.dart';
import '../../../repository/login/login_repository.dart';

class LoginUseCase extends UseCase<LoginResponseDto, LoginDto> {
  final LoginRepository loginRepository;

  LoginUseCase({required this.loginRepository});

  @override
  Future<Either<Failure, LoginResponseDto>> call(params) {
    return loginRepository.login(params) ;
  }
}