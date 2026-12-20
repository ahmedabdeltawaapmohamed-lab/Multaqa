import 'package:multaqa/core/data_base/cache/cache_helper.dart';
import 'package:multaqa/core/routes/app_router.dart';
import 'package:multaqa/core/services/service_located.dart';
import 'package:multaqa/core/utils/app_color.dart';
import 'package:flutter/material.dart';

void main() async {
  setupServiceLocated();
  WidgetsFlutterBinding.ensureInitialized;
  await getIt<CacheHelper>().init();
  runApp(const multaqa());
}

class multaqa extends StatelessWidget {
  const multaqa({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "multaqa",
      theme: ThemeData(scaffoldBackgroundColor: AppColor.background),
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
