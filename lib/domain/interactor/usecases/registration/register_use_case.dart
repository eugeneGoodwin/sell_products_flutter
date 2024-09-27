import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/registration/register_dto.dart';
import 'package:sell_products_flutter/domain/dto/registration/register_response_dto.dart';
import 'package:sell_products_flutter/domain/repository/registration/register_repository.dart';

class RegisterUseCase extends UseCase<RegisterResponseDto, RegisterDto> {
  final RegisterRepository registerRepository;

  RegisterUseCase({required this.registerRepository});

  @override
  Future<Either<Failure, RegisterResponseDto>> call(params) {
    return registerRepository.register(params) ;
  }
}