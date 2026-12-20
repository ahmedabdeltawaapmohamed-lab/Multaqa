import 'package:flutter/material.dart';
import 'package:multaqa/core/utils/app_assets.dart';
import 'package:multaqa/features/outh/presention/sms_code.dart';

class FindAccountPage extends StatefulWidget {
  const FindAccountPage({super.key});

  @override
  State<FindAccountPage> createState() => _FindAccountPageState();
}

class _FindAccountPageState extends State<FindAccountPage> {
  static const _bg = Color(0xFF12111A);
  static const _card = Color(0xFF1B1A26);
  static const _primary = Color(0xFF6C55E8);
  static const _accent = Color(0xFF7C5CFF);
  static const _hint = Color(0xFF8E8CA3);

  // بدّلها بالنتايج اللي راجعة من الـ API
  final List<String> accounts = ['Ahmed Mohamed'];
  int? selectedIndex = 0;

  void _onContinue() {
    if (selectedIndex == null) return;
    final account = accounts[selectedIndex!];
    // TODO: روح للصفحة اللي بعدها وابعت الحساب المختار
    // Navigator.push(context, MaterialPageRoute(
    //   builder: (_) => NextPage(account: account),
    // ));
    debugPrint('Selected: $account');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              // اللوجو
              Center(
                child: Image.asset(
                  (Assets.assets_multaqa),
                  width: 100,
                  height: 100,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.groups_rounded,
                    size: 100,
                    color: _accent,
                  ),
                ),
              ),

              const SizedBox(height: 50),

              const Text(
                'Choose your account',
                style: TextStyle(
                  color: _accent,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'mobile number that you entered.',
                style: TextStyle(color: _hint, fontSize: 12),
              ),

              const SizedBox(height: 30),

              // قايمة الحسابات
              Expanded(
                child: ListView.separated(
                  itemCount: accounts.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final isSelected = selectedIndex == i;
                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        setState(() => selectedIndex = i);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SmsCodePage(
                              name: '',
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: _card,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected ? _primary : Colors.transparent,
                            width: 1.2,
                          ),
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              radius: 22,
                              backgroundColor: Colors.transparent,
                              child: Icon(
                                Icons.person_outline,
                                size: 34,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                accounts[i],
                                style: const TextStyle(
                                  color: _accent,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right,
                              color: _hint,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // زرار Continue
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: selectedIndex == null ? null : _onContinue,
                  style: FilledButton.styleFrom(
                    backgroundColor: _primary,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: _primary.withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Continue'),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
