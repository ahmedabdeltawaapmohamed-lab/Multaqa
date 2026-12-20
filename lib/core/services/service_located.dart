import 'package:multaqa/core/data_base/cache/cache_helper.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
void setupServiceLocated() {
  getIt.registerSingleton<CacheHelper>(CacheHelper());
}
