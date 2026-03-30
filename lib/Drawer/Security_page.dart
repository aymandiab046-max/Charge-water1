import 'package:flutter/material.dart';

class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});

  @override
  State<SecurityPage> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityPage> {
  final TextEditingController currentPasswordController =
      TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool isPinEnabled = false;

  // 👇 التحكم في إظهار/إخفاء الباسورد
  bool isCurrentHidden = true;
  bool isNewHidden = true;
  bool isConfirmHidden = true;

  // 👇 دالة التحقق من قوة الباسورد
  String? validatePassword(String password) {
    if (password.isEmpty) return "ادخل كلمة المرور";
    if (password.length < 6) return "لازم تكون 6 حروف على الأقل";
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return "لازم تحتوي على حرف كبير";
    }
    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return "لازم تحتوي على رقم";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الأمان"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              "تغيير كلمة المرور",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            // ✅ كلمة المرور الحالية
            TextField(
              controller: currentPasswordController,
              obscureText: isCurrentHidden,
              decoration: InputDecoration(
                labelText: "كلمة المرور الحالية",
                prefixIcon: const Icon(Icons.lock),
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isCurrentHidden = !isCurrentHidden;
                    });
                  },
                  icon: Icon(
                    isCurrentHidden
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // ✅ كلمة المرور الجديدة
            TextField(
              controller: newPasswordController,
              obscureText: isNewHidden,
              decoration: InputDecoration(
                labelText: "كلمة المرور الجديدة",
                prefixIcon: const Icon(Icons.lock_outline),
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isNewHidden = !isNewHidden;
                    });
                  },
                  icon: Icon(
                    isNewHidden
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // ✅ تأكيد كلمة المرور
            TextField(
              controller: confirmPasswordController,
              obscureText: isConfirmHidden,
              decoration: InputDecoration(
                labelText: "تأكيد كلمة المرور",
                prefixIcon: const Icon(Icons.lock_reset),
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isConfirmHidden = !isConfirmHidden;
                    });
                  },
                  icon: Icon(
                    isConfirmHidden
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // ✅ PIN
            SwitchListTile(
              title: const Text("تفعيل رمز PIN"),
              subtitle: const Text("حماية إضافية عند فتح التطبيق"),
              value: isPinEnabled,
              onChanged: (value) {
                setState(() {
                  isPinEnabled = value;
                });
              },
            ),

            const SizedBox(height: 25),

            // ✅ زر الحفظ
            ElevatedButton(
              onPressed: () {
                String newPass = newPasswordController.text;
                String confirmPass = confirmPasswordController.text;

                // تحقق من الشروط
                String? error = validatePassword(newPass);
                if (error != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(error)),
                  );
                  return;
                }

                // تحقق من التطابق
                if (newPass != confirmPass) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("كلمة المرور غير متطابقة")),
                  );
                  return;
                }

                // نجاح
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("تم تحديث كلمة المرور بنجاح")),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("حفظ التغييرات"),
            ),
          ],
        ),
      ),
    );
  }
}