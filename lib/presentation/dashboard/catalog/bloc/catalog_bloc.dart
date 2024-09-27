import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';
import 'package:sell_products_flutter/domain/dto/order/order_item_dto.dart';
import 'package:sell_products_flutter/domain/entity/order/order_entity.dart';
import 'package:sell_products_flutter/domain/entity/order/order_item_entity.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/cart/add_order_item_to_cart_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/cart/create_cart_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/cart/is_cart_exist_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/product/get_products_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/user/get_current_userid_use_case.dart';
import 'package:sell_products_flutter/presentation/dashboard/catalog/bloc/catalog_state.dart';
import 'package:sell_products_flutter/presentation/dashboard/catalog/bloc/catalog_event.dart';

class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  final GetProductsUseCase getProductsUseCase;
  final IsCartExistUseCase isCartExistUseCase;
  final AddOrderItemToCartUseCase addOrderItemToCartUseCase;
  final CreateCartUseCase createCartUseCase;
  final GetCurrentUserIdUseCase getCurrentUserIdUseCase;

  CatalogBloc({required this.getProductsUseCase, 
    required this.addOrderItemToCartUseCase, 
    required this.createCartUseCase, 
    required this.getCurrentUserIdUseCase, 
    required this.isCartExistUseCase}) : super(CatalogStateInit()){
    on<CatalogEventGetProducts>(_onGetProducts);
    on<CatalogEventAddCart>(_onAddCart);
  }

  CatalogState _setIsLoading(bool isLoading) {
    return CatalogStateLoading(isLoading: isLoading);
  }

  Future<void> _onGetProducts(CatalogEventGetProducts event, Emitter<CatalogState> emit) async {
    emit(_setIsLoading(true));
    var result = await getProductsUseCase.call(NoParams());
    emit(_setIsLoading(false));
    result.fold(
      (l) {
        emit(CatalogStateError(message: l.toString()));
      }, 
      (r) {
       emit(CatalogStateSuccess(products: r));
      }
    );
  }

  Future<void> _onAddCart(CatalogEventAddCart event, Emitter<CatalogState> emit) async {
    var isCartExistResult = await isCartExistUseCase.call(NoParams());
    await isCartExistResult.fold(
      (l) { emit(CatalogStateError(message: l.toString())); }, 
      (r) async { 
        if(!r) {
          var userId = getCurrentUserIdUseCase.call(NoParams());
          final OrderDto dto = _initCart(userId, event.item);
          await createCartUseCase.call(dto);
        } else {
            await addOrderItemToCartUseCase.call(event.item);
        }
      }
    );
  }

  OrderDto _initCart(String userid, OrderItemDto item) {
    OrderEntity entity = OrderEntity(userId: userid, description: "", orderDate: _getTimeNow(), status: "new");
    entity.addOrderItem(OrderItemEntity.fromDto(item));
    return entity.toDto();
  }

  String _getTimeNow() {
    DateTime now = DateTime.now();
    return DateFormat('EEE d MMM yyyy').format(now);
  }
}