// import 'dart:ui';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_ayman/screen/Home_Page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _userController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _hidePassword = true;

  @override
  void dispose() {
    _userController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const waterCyan = Color(0xFF00E5FF);

    return Scaffold(
      body: Container(
        color: Colors.black,
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.2)),
            ),

            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(10),
                child: FadeInUp(
                  duration: const Duration(milliseconds: 600),
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                        child: Container(
                          padding: const EdgeInsets.all(25),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.2),
                              width: 1.5,
                            ),
                          ),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ElasticInDown(
                                  child: const Icon(
                                    Icons.water_drop,
                                    size: 70,
                                    color: waterCyan,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  "إنشاء حساب جديد",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 30),

                                _buildTextField(
                                  controller: _userController,
                                  hint: "اسم المستخدم",
                                  icon: Icons.person,
                                  color: waterCyan,
                                  validator: (v) => (v == null || v.isEmpty)
                                      ? "أدخل اسم المستخدم"
                                      : null,
                                ),
                                const SizedBox(height: 25),

                                _buildTextField(
                                  controller: _phoneController,
                                  hint: "رقم الهاتف",
                                  icon: Icons.phone,
                                  color: waterCyan,
                                  isNumber: true,
                                  validator: (v) {
                                    if (v == null || v.isEmpty)
                                      return "أدخل رقم الهاتف";
                                    if (v.length != 11)
                                      return "يجب أن يكون 11 رقم";
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 25),

                                _buildTextField(
                                  controller: _emailController,
                                  hint: "البريد الإلكتروني",
                                  icon: Icons.email,
                                  color: waterCyan,
                                  validator: (v) {
                                    if (v == null || v.isEmpty)
                                      return "أدخل البريد الإلكتروني";
                                    if (!v.contains('@'))
                                      return "يجب أن يحتوي على @";
                                    if (!v.endsWith('gmail.com'))
                                      return "يجب أن ينتهي بـ gmail.com";
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 25),

                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: _hidePassword,
                                  style: const TextStyle(color: Colors.white),
                                  decoration:
                                      _inputDecoration(
                                        "كلمة السر",
                                        Icons.lock,
                                        waterCyan,
                                      ).copyWith(
                                        suffixIcon: IconButton(
                                          icon: Icon(
                                            _hidePassword
                                                ? Icons.visibility_off
                                                : Icons.visibility,
                                            color: Colors.white,
                                          ),
                                          onPressed: () => setState(
                                            () =>
                                                _hidePassword = !_hidePassword,
                                          ),
                                        ),
                                      ),
                                  validator: (v) => (v == null || v.isEmpty)
                                      ? "أدخل كلمة السر"
                                      : (v.length < 6
                                            ? "كلمة السر ضعيفة"
                                            : null),
                                ),

                                const SizedBox(height: 25),

                                // 🔥 فاصل
                                Row(
                                  children: const [
                                    Expanded(
                                      child: Divider(color: Colors.white30),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      child: Text(
                                        "أو",
                                        style: TextStyle(color: Colors.white70),
                                      ),
                                    ),
                                    Expanded(
                                      child: Divider(color: Colors.white30),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 20),

                                // 🔥 زر Google
                                Center(
                                  child: ElevatedButton.icon(
                                    onPressed: () {},
                                    icon: Image.asset(
                                      "assets/googel.png",
                                      height: 24,
                                    ),
                                    label: const Text(
                                      "Login with Google",
                                      style: TextStyle(fontSize: 15),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      foregroundColor: Colors.black,
                                      elevation: 3,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 25,
                                        vertical: 14,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                        side: BorderSide(
                                          color: Colors.grey.shade300,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 25),

                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      if (_formKey.currentState!.validate()) {
                                        final prefs =
                                            await SharedPreferences.getInstance();
                                        await prefs.setBool('isLoggedIn', true);
                                        await prefs.setString(
                                          'userName',
                                          _userController.text,
                                        );

                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => HomePage(
                                              userName: _userController.text,
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: waterCyan,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 18,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                    ),
                                    child: const Text(
                                      "إنشاء حساب",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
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
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required Color color,
    required String? Function(String?)? validator,
    bool isNumber = false,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber
          ? TextInputType.phone
          : hint.contains("البريد")
          ? TextInputType.emailAddress
          : TextInputType.text,
      style: const TextStyle(color: Colors.white),
      inputFormatters: isNumber
          ? [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(11),
            ]
          : [],
      decoration: _inputDecoration(hint, icon, color),
      validator: validator,
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon, Color color) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white60),
      prefixIcon: Icon(icon, color: color),
      filled: true,
      fillColor: Colors.white.withOpacity(0.1),
      contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: color),
      ),
      errorStyle: const TextStyle(color: Colors.yellowAccent),
    );
  }
}
