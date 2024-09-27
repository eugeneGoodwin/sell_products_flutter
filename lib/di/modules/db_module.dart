
import 'package:sell_products_flutter/data/datasources/local/app_database.dart';
import '../injection/injection.dart';

class DBModule extends DIModule {
  @override
  Future<void> provides() async {
    //final database = await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    //getIt.registerSingleton<AppDatabase>(database);

    getIt.registerSingletonAsync<AppDatabase>(() async {
      final database = await $FloorAppDatabase.databaseBuilder('app_database.db').build();
      return database;
    });
  }
}