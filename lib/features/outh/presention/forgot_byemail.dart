import 'package:flutter/material.dart';
import 'package:multaqa/features/outh/presention/forgot_by_phone.dart';

void main() => runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark(useMaterial3: true).copyWith(
          scaffoldBackgroundColor: const Color(0xFF14131D),
        ),
        home: const ForgetPassScreen(),
      ),
    );

const _accent = Color(0xFF6C52E8);
const _link = Color(0xFF6A55E0);
const _field = Color(0xFF1B1A27);

/// الصفحة الأولى: forget pass (بحث بالإيميل)
class ForgetPassScreen extends StatefulWidget {
  const ForgetPassScreen({super.key});

  @override
  State<ForgetPassScreen> createState() => _ForgetPassScreenState();
}

class _ForgetPassScreenState extends State<ForgetPassScreen> {
  final _email = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, c) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: c.maxHeight),
              child: IntrinsicHeight(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 48),
                      Center(
                        child: Image.asset(
                          'assets/images/Multaqa Gradient Community Logo 1 (3).png',
                          errorBuilder: (_, __, ___) => const Icon(
                              Icons.groups_rounded,
                              size: 64,
                              color: _accent),
                        ),
                      ),
                      const SizedBox(height: 56),
                      const Text(
                        'Find your account',
                        style: TextStyle(
                            color: _link,
                            fontSize: 16,
                            fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 8),
                      const Padding(
                        padding: EdgeInsets.only(left: 9),
                        child: Text(
                          'Enter your email address',
                          style: TextStyle(fontSize: 12.5, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 42),
                      const Padding(
                        padding: EdgeInsets.only(left: 3),
                        child: Text(
                          'Email',
                          style: TextStyle(fontSize: 12.5, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        style: const TextStyle(color: Colors.white),
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        autofillHints: const [AutofillHints.email],
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: _field,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 14),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(color: _accent),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ForgetPass2Screen(),
                              ),
                            );
                          },
                          child: const Text(
                            'Search using mobile phone number',
                            style: TextStyle(
                              color: _link,
                              fontSize: 11,
                              decoration: TextDecoration.underline,
                              decorationColor: _link,
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(6, 24, 6, 24),
                        child: SizedBox(
                          width: double.infinity,
                          height: 46,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _accent,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            child: const Text('Continue',
                                style: TextStyle(fontSize: 13)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
