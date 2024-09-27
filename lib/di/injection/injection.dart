import 'package:get_it/get_it.dart';

import '../modules/api_module.dart';
import '../modules/share_pref_module.dart';
import '../modules/bloc_module.dart';
import '../modules/db_module.dart';
import '../modules/repository_module.dart';

GetIt getIt = GetIt.instance;

abstract class DIModule {
  void provides();
}

class Injection {
  static Future<void> inject() async {
    await SharedPrefModule().provides();
    await DBModule().provides();
    await ApiModule().provides();
    await RepositoryModule().provides();
    await BlocModule().provides();
  }
}