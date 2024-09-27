import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/cart/get_cart_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/cart/is_cart_exist_use_case.dart';
import 'package:sell_products_flutter/presentation/dashboard/cart/bloc/cart_state.dart';
import 'package:sell_products_flutter/presentation/dashboard/cart/bloc/cart_event.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final GetCartUseCase getCartUseCase;
  final IsCartExistUseCase isCartExistUseCase;

  CartBloc({ required this.getCartUseCase,
    required this.isCartExistUseCase}) : super(CartStateInit()){
    on<CartEventGetOrder>(_onGetCart);
    on<CartEventChangeCart>(_onChangeCart);
  }

  CartState _setIsLoading(bool isLoading) {
    return CartStateLoading(isLoading: isLoading);
  }

  Future<void> _onGetCart(CartEventGetOrder event, Emitter<CartState> emit) async {

    emit(_setIsLoading(true));
    var isCartExistResult = await isCartExistUseCase.call(NoParams());
    await isCartExistResult.fold(
      (l) { 
        emit(_setIsLoading(false));
        emit(CartStateError(message: l.toString())); 
      }, 
      (r) async {
        if(r) {
          var result = await getCartUseCase.call(NoParams());
          emit(_setIsLoading(false));
          await result.fold(
            (l) {
              emit(CartStateError(message: l.toString()));
            }, 
            (r) async {
              emit(CartStateSuccess(order: r));
            }
          );
        } else {
          emit(_setIsLoading(false));
          emit(CartStateEmpty());
        }
       }
    );
  }

  Future<void> _onChangeCart(CartEventChangeCart event, Emitter<CartState> emit) async {
    emit(CartStateSuccess(order: event.dto));
  }
}