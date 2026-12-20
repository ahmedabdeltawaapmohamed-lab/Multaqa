import 'package:flutter_test/flutter_test.dart';
import 'package:multaqa/core/data_base/cache/cache_helper.dart';
import 'package:multaqa/core/services/service_located.dart';
import 'package:multaqa/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();

    // تهيئة SharedPreferences وهمية لبيئة الاختبار
    SharedPreferences.setMockInitialValues({});

    // تسجيل الخدمات وتهيئة CacheHelper
    if (!getIt.isRegistered<CacheHelper>()) {
      setupServiceLocated();
    }
    await getIt<CacheHelper>().init();
  });

  testWidgets('Multaqa smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const multaqa());
    await tester.pump();

    expect(find.byType(multaqa), findsOneWidget);

    // تعدية الـ 3 ثواني الخاصة بـ SplashView وإنهاء الانتقال
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });
}
