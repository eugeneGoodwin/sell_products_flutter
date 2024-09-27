import 'package:dartz/dartz.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';
import 'package:sell_products_flutter/domain/common/error/failures.dart';

import 'package:sell_products_flutter/domain/dto/product/product_dto.dart';
import 'package:sell_products_flutter/domain/repository/product/product_repository.dart';

class GetProductsUseCase extends UseCase<List<ProductDto>, NoParams> {
  final ProductRepository productRepository;

  GetProductsUseCase({required this.productRepository});

  @override
  Future<Either<Failure, List<ProductDto>>> call(params) {
    return productRepository.getProducts();
  }
}