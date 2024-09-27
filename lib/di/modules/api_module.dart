
import 'package:sell_products_flutter/data/datasources/remote/login/login_remote_impl.dart';
import 'package:sell_products_flutter/data/datasources/remote/order/order_remote_impl.dart';
import 'package:sell_products_flutter/data/datasources/remote/product/product_remote_impl.dart';
import 'package:sell_products_flutter/data/datasources/remote/register/register_remote_impl.dart';
import 'package:sell_products_flutter/data/datasources/remote/user/user_remote_impl.dart';
import 'package:sell_products_flutter/data/repository/login/source/login_remote.dart';
import 'package:sell_products_flutter/data/common/dio_client.dart';
import 'package:sell_products_flutter/data/repository/order/source/order_remote.dart';
import 'package:sell_products_flutter/data/repository/product/source/product_remote.dart';
import 'package:sell_products_flutter/data/repository/registration/source/register_remote.dart';
import 'package:sell_products_flutter/data/repository/user/source/user_remote.dart';
import '../injection/injection.dart';

class ApiModule extends DIModule {
  @override
  Future<void> provides() async {
    final dio = await DioClient.setup();

    getIt
      ..registerSingleton(dio)
      ..registerSingleton<LoginRemote>(LoginRemoteImpl(dio: dio))
      ..registerSingleton<RegisterRemote>(RegisterRemoteImpl(dio: dio))
      ..registerSingleton<OrderRemote>(OrderRemoteImpl(dio: dio))
      ..registerSingleton<ProductRemote>(ProductRemoteImpl(dio: dio))
      ..registerSingleton<UserRemote>(UserRemoteImpl(dio: dio));
  }
}