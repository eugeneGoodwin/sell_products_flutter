import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/user/user_dto.dart';
import 'package:sell_products_flutter/domain/repository/user/user_repository.dart';
import 'package:sell_products_flutter/data/repository/user/source/user_remote.dart';
import 'package:sell_products_flutter/data/datasources/common/shared_preferrence_provider.dart';
import 'package:sell_products_flutter/domain/common/error/exceptions.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemote userRemote;
  final SharedPreferenceProvider prefsProvider;

  UserRepositoryImpl({ required this.userRemote, required this.prefsProvider });

  @override
  Future<Either<Failure, UserDto>> getUser(String userid) async {
    try{
      var token = prefsProvider.getToken();
      var result = await userRemote.getUser(token, userid);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } on Exception catch(e){
      return Left(NetworkFailure(e.toString()));
    }
  }

  @override
  String getCurrentUserId() {
    return prefsProvider.getUserId();
  }

  @override
  Future<Either<Failure, bool>> setCurrentUserId(String userid) async {
    var result = await prefsProvider.saveUserId(userid);
    return Right(result);
  }
}