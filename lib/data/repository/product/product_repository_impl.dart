import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/product/product_dto.dart';
import 'package:sell_products_flutter/domain/repository/product/product_repository.dart';
import 'package:sell_products_flutter/data/repository/product/source/product_remote.dart';
import 'package:sell_products_flutter/data/datasources/common/shared_preferrence_provider.dart';
import 'package:sell_products_flutter/domain/common/error/exceptions.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemote productRemote;
  final SharedPreferenceProvider prefsProvider;

  ProductRepositoryImpl({ required this.productRemote, required this.prefsProvider });

  @override
  Future<Either<Failure, List<ProductDto>>> getProducts() async {
    try{
      var token = prefsProvider.getToken();
      var result = await productRemote.getProducts(token);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } on Exception catch(e){
      return Left(NetworkFailure(e.toString()));
    }
  }
}