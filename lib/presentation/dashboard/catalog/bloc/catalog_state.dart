import 'package:equatable/equatable.dart';
import 'package:sell_products_flutter/domain/dto/product/product_dto.dart';

abstract class CatalogState extends Equatable {}

class CatalogStateInit implements CatalogState{
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class CatalogStateLoading implements CatalogState {
  final bool isLoading;

  CatalogStateLoading({required this.isLoading});
  
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class CatalogStateSuccess implements CatalogState {
  final List<ProductDto> products;

  CatalogStateSuccess({required this.products});

  @override
  List<Object?> get props => [products];

  @override
  bool? get stringify => false;
}

class CatalogStateError implements CatalogState {
  final String message;

  CatalogStateError({required this.message});
  
  @override
  List<Object?> get props => [message];

  @override
  bool? get stringify => false;
}