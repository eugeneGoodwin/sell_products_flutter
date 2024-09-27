import 'package:flutter/material.dart';

import 'package:sell_products_flutter/environment/configuration/configurations.dart';
import 'package:sell_products_flutter/di/injection/injection.dart';
import 'package:sell_products_flutter/presentation/navigation/router.dart';

final Map<String, dynamic> environment = {
  'environment': 'dev',
  'app_name': 'SellProductsFlutter',
  'baseUrl': 'https://sellproducts.com/api/',
  'defaultLanguage': 'en',
};

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Configurations().setConfigurationValues(environment);
  await Injection.inject();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getIt.allReady(),
      builder: (context, snapshot){
        if(snapshot.hasData){
          return MaterialApp(
            onGenerateRoute: AppRouter.generateRoute,
            initialRoute: AppRouter.ROUTE_SPLASH,
            title: "SellProductsFlutter",
            theme: ThemeData(
              primarySwatch: Colors.blue,
              scaffoldBackgroundColor: Colors.white,
              cardColor: Colors.white
            ),
          );
        }else{
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }
}
