import 'package:flutter/material.dart';
import 'package:flutter_ayman/salver.dart';

class HistoryPage extends StatefulWidget {
  @override
  _HistoryPageState createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  SqlDb sqlDb = SqlDb();
  List<Map> charges = [];

  @override
  void initState() {
    super.initState();
    loadCharges();
  }

  Future<void> loadCharges() async {
    List<Map> data = await sqlDb.getCharges();
    setState(() {
      charges = data;
    });
  }

  Future<void> deleteCharge(int id) async {
    await sqlDb.deleteCharge(id);
    await loadCharges();
  }

  Future<void> deleteAllCharges() async {
    await sqlDb.deleteAllCharges();
    await loadCharges();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("سجل الشحنات"),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_forever),
            onPressed: () async {
              // تأكيد قبل مسح الكل
              bool? confirm = await showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text("تأكيد"),
                  content: Text("هل تريد مسح كل السجل؟"),
                  actions: [
                    TextButton(
                      child: Text("إلغاء"),
                      onPressed: () => Navigator.of(ctx).pop(false),
                    ),
                    TextButton(
                      child: Text("مسح"),
                      onPressed: () => Navigator.of(ctx).pop(true),
                    ),
                  ],
                ),
              );
              if (confirm == true) {
                await deleteAllCharges();
              }
            },
          ),
        ],
      ),
      body: charges.isEmpty
          ? Center(child: Text("لا يوجد شحنات"))
          : ListView.builder(
              itemCount: charges.length,
              itemBuilder: (context, index) {
                final charge = charges[index];
                return ListTile(
                  title: Text("${charge['userName']}"),
                  subtitle: Text(
                    "المبلغ: ${charge['amount']} - التاريخ: ${charge['date']}",
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      // تأكيد قبل مسح عملية واحدة
                      bool? confirm = await showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: Text("تأكيد"),
                          content: Text("هل تريد مسح هذه العملية؟"),
                          actions: [
                            TextButton(
                              child: Text("إلغاء"),
                              onPressed: () => Navigator.of(ctx).pop(false),
                            ),
                            TextButton(
                              child: Text("مسح"),
                              onPressed: () => Navigator.of(ctx).pop(true),
                            ),
                          ],
                        ),
                      );
                      if (confirm == true) {
                        await deleteCharge(charge['id']);
                      }
                    },
                  ),
                );
              },
            ),
    );
  }
}
