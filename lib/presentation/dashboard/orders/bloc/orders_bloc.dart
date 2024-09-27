import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_products_flutter/domain/interactor/base/usecase.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/order/get_orders_use_case.dart';
import 'package:sell_products_flutter/presentation/dashboard/orders/bloc/orders_event.dart';
import 'package:sell_products_flutter/presentation/dashboard/orders/bloc/orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final GetOrdersUseCase getOrdersUseCase;

  OrdersBloc({required this.getOrdersUseCase}) : super(OrdersStateInit()){
    on<OrdersEventGetOrders>(_onOrders);
  }

  OrdersState _setIsLoading(bool isLoading) {
    return OrdersStateLoading(isLoading: isLoading);
  }

  Future<void> _onOrders(OrdersEventGetOrders event, Emitter<OrdersState> emit) async {
    emit(_setIsLoading(true));
    var result = await getOrdersUseCase.call(NoParams());
    emit(_setIsLoading(false));
    result.fold(
      (l) {
        emit(OrdersStateError(message: l.toString()));
      }, 
      (r) {
       emit(OrdersStateSuccess(orders: r));
      }
    );
  }
}