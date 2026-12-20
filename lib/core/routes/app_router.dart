import 'package:multaqa/features/Onpordening/presention/views/onpordingview.dart';
import 'package:multaqa/features/outh/presention/sign_in.dart';
import 'package:multaqa/features/outh/presention/sign_up.dart';
import 'package:go_router/go_router.dart';

import '../../features/splash/views/splash_view.dart';

final GoRouter router = GoRouter(routes: [
  GoRoute(
    path: "/",
    builder: (context, state) => const SplashView(),
  ),
  GoRoute(
    path: "/on_pording",
    builder: (context, state) => const OnPording(),
  ),
  GoRoute(
    path: "/sign_up",
    builder: (context, state) => const SignupScreen(),
  ),
  GoRoute(
    path: "/sign_in",
    builder: (context, state) => const SigninScreen(),
  ),
]);
