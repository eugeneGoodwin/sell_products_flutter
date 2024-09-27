import 'package:sell_products_flutter/domain/dto/product/product_dto.dart';

abstract class ProductRemote {
    Future<List<ProductDto>> getProducts(String token);
}