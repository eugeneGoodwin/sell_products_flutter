import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/login/login_dto.dart';
import 'package:sell_products_flutter/domain/dto/login/login_response_dto.dart';
import 'package:sell_products_flutter/domain/repository/login/login_repository.dart';
import 'package:sell_products_flutter/data/repository/login/source/login_remote.dart';
import 'package:sell_products_flutter/domain/common/error/exceptions.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemote loginRemote;

  LoginRepositoryImpl({ required this.loginRemote });

  @override
  Future<Either<Failure, LoginResponseDto>> login(LoginDto loginDto) async {
    try{
      var result = await loginRemote.login(loginDto);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } on Exception catch(e){
      return Left(NetworkFailure(e.toString()));
    }
  }
}