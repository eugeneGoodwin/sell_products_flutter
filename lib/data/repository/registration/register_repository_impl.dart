import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/registration/register_dto.dart';
import 'package:sell_products_flutter/domain/dto/registration/register_response_dto.dart';
import 'package:sell_products_flutter/domain/repository/registration/register_repository.dart';
import 'package:sell_products_flutter/data/repository/registration/source/register_remote.dart';
import 'package:sell_products_flutter/domain/common/error/exceptions.dart';

class RegisterRepositoryImpl implements RegisterRepository {
  final RegisterRemote registerRemote;

  RegisterRepositoryImpl({ required this.registerRemote });

  @override
  Future<Either<Failure, RegisterResponseDto>> register(RegisterDto registerDto) async {
    try{
      var result = await registerRemote.register(registerDto);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } on Exception catch(e){
      return Left(NetworkFailure(e.toString()));
    }
  }
}