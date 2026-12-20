import 'package:multaqa/core/data_base/cache/cache_helper.dart';
import 'package:multaqa/core/functoins/navigation.dart';
import 'package:multaqa/core/services/service_located.dart';
import 'package:multaqa/core/utils/app_assets.dart';
import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      bool onboardingVisited =
          getIt<CacheHelper>().getData(key: "onpording visited") ?? false;

      if (onboardingVisited) {
        customreplaceNavigate(context, "/sign_up");
      } else {
        customreplaceNavigate(context, "/on_pording");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Image.asset(Assets.assets_multaqa),
        ),
      ),
    );
  }
}




