import 'package:shared_preferences/shared_preferences.dart';
import '../injection/injection.dart';

import 'package:sell_products_flutter/data/datasources/common/shared_preferrence_provider.dart';

class SharedPrefModule extends DIModule {
  @override
  Future<void> provides() async {
    getIt.registerSingletonAsync<SharedPreferences>(() => SharedPreferences.getInstance());
    await getIt.isReady<SharedPreferences>(); 
    getIt.registerSingleton<SharedPreferenceProvider>(SharedPreferenceProvider(pref: getIt.get<SharedPreferences>()));
  }
}