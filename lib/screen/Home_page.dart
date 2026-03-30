import 'package:flutter/material.dart';
import 'package:flutter_ayman/salver.dart';

import '../widgets Home/top_section.dart';
import '../widgets Home/service_card.dart';
import '../widgets Home/app_drawer.dart';
import '../widgets Home/background.dart';



import 'History_page.dart';
import 'Consumption_page.dart';
import 'Support_page.dart';
import 'WaterCharge_page.dart';

import 'package:provider/provider.dart';
import 'package:flutter_ayman/Drawer/theme_provider.dart';

class HomePage extends StatefulWidget {
  final String userName;

  const HomePage({super.key, required this.userName});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with TickerProviderStateMixin {
  SqlDb sqlDb = SqlDb();
  double balance = 0.0;
  int? userId;

  late AnimationController _topSectionController;
  late AnimationController _cardsRotationController;

  @override
  void initState() {
    super.initState();
    loadBalance();

    _topSectionController =
        AnimationController(vsync: this, duration: const Duration(seconds: 6))
          ..repeat();

    _cardsRotationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 4))
          ..repeat();
  }

  @override
  void dispose() {
    _topSectionController.dispose();
    _cardsRotationController.dispose();
    super.dispose();
  }

  loadBalance() async {
    var users = await sqlDb.getUsers();

    if (users.isNotEmpty) {
      setState(() {
        userId = users[0]['id'];
        balance = users[0]['balance'];
      });
    } else {
      await sqlDb.addCustomer(widget.userName);
      loadBalance();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
     drawer: AppDrawer(userName: widget.userName),
      body: Stack(
        children: [
        //  _buildBackground(),

          SafeArea(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Column(
                children: [
                  _buildAppBar(),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// 🔥 Top Section (المقسومة)
                          TopSection(
                            userName: widget.userName,
                            balance: balance,
                            controller: _topSectionController,
                          ),

                          const SizedBox(height: 35),

                          const Padding(
                            padding: EdgeInsets.only(right: 10),
                            child: Text(
                              "الخدمات الأساسية",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          /// 🔥 الكروت
                          GridView.count(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisCount: 2,
                            mainAxisSpacing: 20,
                            crossAxisSpacing: 20,
                            children: [
                              ServiceCard(
                                icon: Icons.vibration,
                                title: "شحن الكارت",
                                colors: [
                                  Colors.blue,
                                  Colors.cyan,
                                  Colors.blueAccent,
                                  Colors.blue,
                                ],
                                onTap: () => _handleChargeNavigation(),
                                controller: _cardsRotationController,
                              ),
                              ServiceCard(
                                icon: Icons.history,
                                title: "السجل",
                                colors: [
                                  Colors.orange,
                                  Colors.redAccent,
                                  Colors.yellow,
                                  Colors.orange,
                                ],
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => HistoryPage()),
                                ),
                                controller: _cardsRotationController,
                              ),
                              ServiceCard(
                                icon: Icons.water_drop,
                                title: "الاستهلاك",
                                colors: [
                                  Colors.green,
                                  Colors.tealAccent,
                                  Colors.lime,
                                  Colors.green,
                                ],
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => ConsumptionPage()),
                                ),
                                controller: _cardsRotationController,
                              ),
                              ServiceCard(
                                icon: Icons.support_agent,
                                title: "الدعم",
                                colors: [
                                  Colors.purple,
                                  Colors.pinkAccent,
                                  Colors.deepPurple,
                                  Colors.purple,
                                ],
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => SupportPage()),
                                ),
                                controller: _cardsRotationController,
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _buildBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.fromARGB(255, 51, 114, 185),
            Color.fromARGB(255, 210, 220, 228),
            Color.fromARGB(255, 189, 37, 57),
          ],
        ),
      ),
    );
  }

  /// 🔵 AppBar
 Widget _buildAppBar() {
  final themeProvider = Provider.of<ThemeProvider>(context);
  final isDark = themeProvider.isDark;

  return AppBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: true,
    title: Text(
      "قطاع المياه",
      style: TextStyle(
        color: isDark ? Colors.white : Colors.black87,
        fontWeight: FontWeight.bold,
      ),
    ),
    iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black87),
  );
}

  /// 🔵 Navigation
  void _handleChargeNavigation() async {
    final result = await Navigator.push<double>(
      context,
      MaterialPageRoute(
        builder: (_) => WaterChargePage(userId: userId!),
      ),
    );

    if (result != null) {
      await sqlDb.chargeCard(userId!, result);
      loadBalance();
    }
  }

  /// 🔵 Drawer (زي القديم)
  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          const SizedBox(height: 60),
          Text(widget.userName),
        ],
      ),
    );
  }
}