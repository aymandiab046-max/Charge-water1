import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_ayman/widgets/payment_section.dart' show PaymentMethodItem;

import '../widgets/glass_card.dart';
import '../widgets/input_field.dart';
import '../widgets/submit_button.dart';

class WaterChargePage extends StatefulWidget {
  final int userId;

  const WaterChargePage({super.key, required this.userId});

  @override
  State<WaterChargePage> createState() => _WaterChargePageState();
}

class _WaterChargePageState extends State<WaterChargePage> {
  final TextEditingController meterIdController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  String selectedAmount = '';
  String paymentMethod = 'visa';

  @override
  void dispose() {
    meterIdController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // ✅ لون الأيقونات الكبيره
    final iconColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [
                        const Color(0xFF1E1E2C),
                        const Color(0xFF2A2A40),
                        const Color(0xFF121212),
                      ]
                    : [
                        const Color.fromARGB(255, 94, 1, 148),
                        const Color.fromARGB(255, 47, 78, 201),
                        const Color.fromARGB(255, 4, 139, 87),
                      ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 500),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 30),

                          Text(
                            'شحن العداد',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),

                          const SizedBox(height: 30),

                          /// بيانات العداد
                          FadeInRight(
                            child: GlassCard(
                              borderColor: Colors.blueAccent,
                              child: Column(
                                children: [
                                  const SizedBox(height: 15),
                                  InputField(
                                    controller: meterIdController,
                                    hint: "ادخل رقم العداد",
                                    icon: Icons.numbers,
                                    focusColor: Theme.of(context).cardColor,
                                  ),
                                  const SizedBox(height: 15),
                                  ElevatedButton.icon(
                                    onPressed: () {},
                                    icon: Icon(Icons.nfc, color: iconColor),
                                    label: Text(
                                      "قراءة الكارت",
                                      style: Theme.of(context).textTheme.bodyMedium,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          /// قيمة الشحن
                          FadeInLeft(
                            child: GlassCard(
                              borderColor: Colors.purpleAccent,
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.account_balance_wallet,
                                          color: iconColor),
                                      const SizedBox(width: 10),
                                      Text(
                                        "قيمة الشحن",
                                        style: Theme.of(context).textTheme.titleMedium,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 15),

                                  Wrap(
                                    spacing: 10,
                                    runSpacing: 10,
                                    children: ["50", "100", "200", "500"]
                                        .map((amount) {
                                      bool selected = selectedAmount == amount;

                                      return ActionChip(
                                        label: Text("$amount ج.م"),
                                        backgroundColor: selected
                                            ? Theme.of(context).colorScheme.primary
                                            : Theme.of(context).cardColor,
                                        labelStyle: TextStyle(
                                          color: selected
                                              ? Theme.of(context).colorScheme.onPrimary
                                              : Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.color,
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            selectedAmount = amount;
                                            amountController.text = amount;
                                          });
                                        },
                                      );
                                    }).toList(),
                                  ),

                                  const SizedBox(height: 15),

                                  InputField(
                                    controller: amountController,
                                    hint: "أدخل المبلغ",
                                    icon: Icons.monetization_on,
                                    focusColor: Theme.of(context).cardColor,
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          /// وسيلة الدفع
                          FadeInRight(
                            child: GlassCard(
                              borderColor: Colors.orangeAccent,
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.payment, color: iconColor),
                                      const SizedBox(width: 10),
                                      Text(
                                        "وسيلة الدفع",
                                        style: Theme.of(context).textTheme.titleMedium,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 15),

                                  PaymentMethodItem(
                                    value: "visa",
                                    title: "فيزا / ماستر كارد",
                                    icon: Icons.credit_card,
                                    iconColor: Colors.blue,
                                    selectedValue: paymentMethod,
                                    onTap: (value) {
                                      setState(() {
                                        paymentMethod = value;
                                      });
                                    },
                                  ),
                                  PaymentMethodItem(
                                    value: "fawry",
                                    title: "خدمة فوري",
                                    icon: Icons.account_balance,
                                    iconColor: Colors.orange,
                                    selectedValue: paymentMethod,
                                    onTap: (value) {
                                      setState(() {
                                        paymentMethod = value;
                                      });
                                    },
                                  ),
                                  PaymentMethodItem(
                                    value: "wallet",
                                    title: "محفظة إلكترونية",
                                    icon: Icons.phone_android,
                                    iconColor: Colors.green,
                                    selectedValue: paymentMethod,
                                    onTap: (value) {
                                      setState(() {
                                        paymentMethod = value;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 40),

                          SizedBox(
                            width: double.infinity,
                            child: SubmitButton(
                              onPressed: () {
                                String meter = meterIdController.text;
                                String amount = amountController.text;

                                if (meter.isEmpty || amount.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor:
                                          Theme.of(context).colorScheme.surface,
                                      content: Text(
                                        "يرجى إدخال البيانات",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ),
                                  );
                                  return;
                                }

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor:
                                        Theme.of(context).colorScheme.surface,
                                    content: Text(
                                      "تم شحن $amount جنيه",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          /// زر الرجوع
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: iconColor, size: 28),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}