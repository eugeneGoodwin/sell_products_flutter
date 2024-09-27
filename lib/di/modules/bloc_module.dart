import 'package:sell_products_flutter/domain/interactor/usecases/cart/add_order_item_to_cart_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/cart/create_cart_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/cart/get_cart_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/cart/is_cart_exist_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/login/login_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/order/get_orders_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/product/get_products_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/registration/register_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/user/get_current_userid_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/user/get_user_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/user/set_current_userid_use_case.dart';
import 'package:sell_products_flutter/domain/repository/cart/cart_repository.dart';
import 'package:sell_products_flutter/domain/repository/order/order_repository.dart';
import 'package:sell_products_flutter/domain/repository/product/product_repository.dart';
import 'package:sell_products_flutter/domain/repository/registration/register_repository.dart';
import 'package:sell_products_flutter/domain/repository/user/user_repository.dart';
import 'package:sell_products_flutter/presentation/dashboard/cart/bloc/cart_bloc.dart';
import 'package:sell_products_flutter/presentation/dashboard/catalog/bloc/catalog_bloc.dart';
import 'package:sell_products_flutter/presentation/dashboard/orders/bloc/orders_bloc.dart';
import 'package:sell_products_flutter/presentation/dashboard/profile/bloc/profile_bloc.dart';
import 'package:sell_products_flutter/presentation/registration/bloc/register_bloc.dart';

import '../injection/injection.dart';

import 'package:sell_products_flutter/presentation/login/bloc/login_bloc.dart';
import 'package:sell_products_flutter/domain/repository/login/login_repository.dart';

class BlocModule extends DIModule {
  @override
  Future<void> provides() async {
    getIt.registerFactory<LoginBloc>(() => LoginBloc(
          loginUseCase: LoginUseCase(
            loginRepository: getIt<LoginRepository>(),
          ),
          setCurrentUserIdUseCase: SetCurrentUserIdUseCase(
            userRepository: getIt<UserRepository>())
        ));
    getIt.registerFactory<RegisterBloc>(() => RegisterBloc(
          registerUseCase: RegisterUseCase(
            registerRepository: getIt<RegisterRepository>()
          ),
          setCurrentUserIdUseCase: SetCurrentUserIdUseCase(
            userRepository: getIt<UserRepository>())
        ));
    getIt.registerFactory<CatalogBloc>(() => CatalogBloc(
          getProductsUseCase: GetProductsUseCase(
            productRepository: getIt<ProductRepository>()
          ),
          createCartUseCase: CreateCartUseCase(
            cartRepository: getIt<CartRepository>()
          ),
          addOrderItemToCartUseCase: AddOrderItemToCartUseCase(
            cartRepository: getIt<CartRepository>()
          ),
          isCartExistUseCase: IsCartExistUseCase(
            cartRepository: getIt<CartRepository>()
          ),
          getCurrentUserIdUseCase: GetCurrentUserIdUseCase(
            userRepository: getIt<UserRepository>()
          ),
        ));
     getIt.registerFactory<OrdersBloc>(() => OrdersBloc(
          getOrdersUseCase: GetOrdersUseCase(
            orderRepository: getIt<OrderRepository>()
          )
        ));
     getIt.registerFactory<CartBloc>(() => CartBloc(
          getCartUseCase: GetCartUseCase(
            cartRepository: getIt<CartRepository>()
          ),
          isCartExistUseCase: IsCartExistUseCase(
            cartRepository: getIt<CartRepository>()
          )
        ));
     getIt.registerFactory<ProfileBloc>(() => ProfileBloc(
          getUserUseCase: GetUserUseCase(
            userRepository: getIt<UserRepository>()
          )
        ));
  }
}