import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/product/product_dto.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<ProductDto>>> getProducts();
}