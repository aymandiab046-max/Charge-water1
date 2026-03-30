import 'package:flutter/material.dart';
import 'package:wave/wave.dart';
import 'package:wave/config.dart';

class ConsumptionPage extends StatelessWidget {
  const ConsumptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          "معدل الاستهلاك",
          style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
        ),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor ?? Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Theme.of(context).iconTheme.color),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _buildWaveAnimatedCircle(context, 0.48),

              const SizedBox(height: 30),

              Row(
                children: [
                  _buildMiniCard(
                    context,
                    "استهلاك اليوم",
                    "1.2 م³",
                    Icons.water_drop,
                    Colors.blue,
                  ),
                  const SizedBox(width: 15),
                  _buildMiniCard(
                    context,
                    "التكلفة",
                    "5.50 ج.م",
                    Icons.payments,
                    Colors.green,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              _buildSectionTitle(context, "إحصائيات الأسبوع"),
              const SizedBox(height: 15),
              _buildSimpleBarChart(context),

              const SizedBox(height: 30),

              _buildSectionTitle(context, "آخر القراءات"),
              _buildHistoryItem(context, "اليوم", "0.8 م³", "12:30 م"),
              _buildHistoryItem(context, "أمس", "1.5 م³", "09:15 ص"),
            ],
          ),
        ),
      ),
    );
  }

  // 🌊 دائرة الأمواج
  Widget _buildWaveAnimatedCircle(BuildContext context, double percentage) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).scaffoldBackgroundColor, width: 5),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.1),
            blurRadius: 20,
          ),
        ],
      ),
      child: ClipOval(
        child: Stack(
          children: [
            WaveWidget(
              config: CustomConfig(
                gradients: isDark
                    ? [
                        [Colors.blueGrey.shade700, Colors.blueGrey.shade900],
                        [Colors.blueGrey.shade600, Colors.blueGrey.shade800],
                      ]
                    : [
                        [Colors.blue.shade400, Colors.blue.shade800],
                        [Colors.blue.shade200, Colors.blue.shade500],
                      ],
                durations: [15000, 10000],
                heightPercentages: [1.0 - percentage, 1.0 - percentage + 0.03],
              ),
              size: const Size(double.infinity, double.infinity),
              waveAmplitude: 15,
            ),
            Center(
              child: Text(
                "${(percentage * 100).toInt()}%",
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 📊 الكروت
  Widget _buildMiniCard(BuildContext context, String title, String value, IconData icon, Color color) {
    final cardColor = Theme.of(context).cardColor;
    final textColor = Theme.of(context).textTheme.bodySmall?.color;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 10),
            Text(title, style: TextStyle(color: textColor, fontSize: 12)),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  // 📊 الرسم البياني
  Widget _buildSimpleBarChart(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final barColor = isDark ? Colors.tealAccent.shade400 : Colors.blue.shade300;

    return Container(
      height: 170,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _barWithDay(barColor, 0.4, "السبت"),
          _barWithDay(barColor, 0.7, "الأحد"),
          _barWithDay(barColor, 0.9, "الإثنين"),
          _barWithDay(barColor, 0.5, "الثلاثاء"),
          _barWithDay(barColor, 0.8, "الأربعاء"),
          _barWithDay(barColor, 0.3, "الخميس"),
          _barWithDay(barColor, 0.6, "الجمعة"),
        ],
      ),
    );
  }

  // 📌 العمود + اليوم
  Widget _barWithDay(Color color, double h, String day) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 15,
          height: 100 * h,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          day,
          style: const TextStyle(fontSize: 10),
        ),
      ],
    );
  }

  // 📝 عنوان سيكشن
  Widget _buildSectionTitle(BuildContext context, String title) {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    return Text(
      title,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
    );
  }

  // 📜 سجل
  Widget _buildHistoryItem(BuildContext context, String date, String amount, String time) {
    final cardColor = Theme.of(context).cardColor;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return Card(
      color: cardColor,
      margin: const EdgeInsets.only(top: 10),
      child: ListTile(
        leading: Icon(Icons.history, color: Colors.blue),
        title: Text(date, style: TextStyle(color: textColor)),
        subtitle: Text(time, style: TextStyle(color: textColor?.withOpacity(0.7))),
        trailing: Text(
          amount,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.redAccent,
          ),
        ),
      ),
    );
  }
}