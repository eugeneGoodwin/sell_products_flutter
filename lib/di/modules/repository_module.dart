import 'package:sell_products_flutter/data/datasources/common/shared_preferrence_provider.dart';
import 'package:sell_products_flutter/data/repository/cart/cart_repository_impl.dart';
import 'package:sell_products_flutter/data/repository/login/login_repository_impl.dart';
import 'package:sell_products_flutter/data/repository/login/source/login_remote.dart';
import 'package:sell_products_flutter/data/repository/order/order_repository_impl.dart';
import 'package:sell_products_flutter/data/repository/order/source/order_remote.dart';
import 'package:sell_products_flutter/data/repository/product/product_repository_impl.dart';
import 'package:sell_products_flutter/data/repository/product/source/product_remote.dart';
import 'package:sell_products_flutter/data/repository/registration/register_repository_impl.dart';
import 'package:sell_products_flutter/data/repository/registration/source/register_remote.dart';
import 'package:sell_products_flutter/data/repository/user/source/user_remote.dart';
import 'package:sell_products_flutter/data/repository/user/user_repository_impl.dart';
import 'package:sell_products_flutter/domain/repository/cart/cart_repository.dart';
import 'package:sell_products_flutter/domain/repository/login/login_repository.dart';
import 'package:sell_products_flutter/data/datasources/local/app_database.dart';
import 'package:sell_products_flutter/data/datasources/local/dao/order_dao.dart';
import 'package:sell_products_flutter/domain/repository/order/order_repository.dart';
import 'package:sell_products_flutter/domain/repository/product/product_repository.dart';
import 'package:sell_products_flutter/domain/repository/registration/register_repository.dart';
import 'package:sell_products_flutter/domain/repository/user/user_repository.dart';
import '../injection/injection.dart';

class RepositoryModule extends DIModule {
  @override
  Future<void> provides() async {
    getIt.registerFactory<LoginRepository>(() => LoginRepositoryImpl(
            loginRemote: getIt.get<LoginRemote>(),
          ));

    getIt.registerSingletonWithDependencies<OrderDao>(
      () => getIt<AppDatabase>().orderDao,
      dependsOn: [AppDatabase]);

    getIt.registerFactory<OrderRepository>(() => OrderRepositoryImpl(
            orderRemote: getIt.get<OrderRemote>(),
            prefsProvider: getIt.get<SharedPreferenceProvider>()
          ));

    getIt.registerFactory<RegisterRepository>(() => RegisterRepositoryImpl(
            registerRemote: getIt.get<RegisterRemote>(),
          ));

    getIt.registerFactory<ProductRepository>(() => ProductRepositoryImpl(
            productRemote: getIt.get<ProductRemote>(),
            prefsProvider: getIt.get<SharedPreferenceProvider>()
          )); 

    getIt.registerFactory<UserRepository>(() => UserRepositoryImpl(
            userRemote: getIt.get<UserRemote>(),
            prefsProvider: getIt.get<SharedPreferenceProvider>()
          )); 

    getIt.registerFactory<CartRepository>(() => CartRepositoryImpl(
            appDatabase: getIt.get<AppDatabase>(),
            prefsProvider: getIt.get<SharedPreferenceProvider>()
          ));               
  }
}