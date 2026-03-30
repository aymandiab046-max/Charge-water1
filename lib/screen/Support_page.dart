import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportPage extends StatefulWidget {
  const SupportPage({super.key});

  @override
  State<SupportPage> createState() => _SupportPageState();
}

class _SupportPageState extends State<SupportPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController meterController = TextEditingController();
  final TextEditingController transactionController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  bool _isSubmitting = false;

  final String whatsappNumber = "01000000000";

  @override
  void dispose() {
    meterController.dispose();
    transactionController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // ================== Launch Functions ==================

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("لا يمكن فتح الرابط الآن")));
    }
  }

  Future<void> _launchWhatsApp() async {
    final Uri uri = Uri.parse("https://wa.me/$whatsappNumber");
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("لا يمكن فتح واتساب الآن")));
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isSubmitting = true);

      Future.delayed(const Duration(seconds: 2), () {
        setState(() => _isSubmitting = false);

        meterController.clear();
        transactionController.clear();
        descriptionController.clear();

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("تم إرسال طلبك بنجاح ✅")));
      });
    }
  }

  // ================== UI ==================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: const Text("الدعم الفني"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Color(0xFF007EF1), Color(0xFF6AF6FF)],
                ),
              ),
              child: const Column(
                children: [
                  Icon(Icons.support_agent, size: 70, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    "محتاج مساعدة؟",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "اختر نوع المشكلة أو أرسل بلاغك",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 🔘 Quick Buttons
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _quickButton(Icons.warning, "مشكلة في الشحن"),
                _quickButton(Icons.money_off, "تم الخصم ولم يتم الشحن"),
                _quickButton(Icons.history, "استفسار عن عملية"),
                _quickButton(Icons.settings, "مشكلة تقنية"),
              ],
            ),

            const SizedBox(height: 30),

            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                "إرسال بلاغ:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildField(
                        controller: meterController,
                        label: "رقم العداد",
                        icon: Icons.confirmation_number,
                        validator: (value) =>
                            value!.isEmpty ? "رقم العداد مطلوب" : null,
                      ),
                      const SizedBox(height: 15),
                      _buildField(
                        controller: transactionController,
                        label: "رقم العملية (اختياري)",
                        icon: Icons.receipt,
                      ),
                      const SizedBox(height: 15),
                      _buildField(
                        controller: descriptionController,
                        label: "وصف المشكلة",
                        icon: Icons.description,
                        maxLines: 4,
                        validator: (value) =>
                            value!.isEmpty ? "اكتب وصف المشكلة" : null,
                      ),
                      const SizedBox(height: 20),

                      // زر الإرسال
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _isSubmitting ? null : _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 3, 19, 163),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: _isSubmitting
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : const Text(
                                  "إرسال البلاغ",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                "تواصل معنا مباشرة:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.chat, color: Colors.teal),
                    title: const Text("تواصل واتساب"),
                    onTap: _launchWhatsApp,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================== Widgets ==================

  Widget _quickButton(IconData icon, String text) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(icon),
      label: Text(text),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}
