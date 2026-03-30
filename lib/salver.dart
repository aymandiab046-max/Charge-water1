import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class SqlDb {
  static Database? _db;

  Future<Database?> get db async {
    if (_db == null) {
      _db = await initDb();
    }
    return _db;
  }

  initDb() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, 'water_app.db');
    Database mydb = await openDatabase(path, version: 1, onCreate: _onCreate);
    return mydb;
  }

  _onCreate(Database db, int version) async {
    // جدول العملاء
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        balance REAL DEFAULT 0
      )
    ''');

    // جدول الشحنات
    await db.execute('''
      CREATE TABLE charges (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER,
        amount REAL,
        date TEXT
      )
    ''');
  }

  // إضافة عميل جديد
  Future<void> addCustomer(String name) async {
    Database? mydb = await db;
    await mydb!.insert("users", {"name": name, "balance": 0});
  }

  // جلب العملاء
  Future<List<Map>> getUsers() async {
    Database? mydb = await db;
    return await mydb!.query("users");
  }

  // شحن كارت عميل
  Future<void> chargeCard(int userId, double amount) async {
    Database? mydb = await db;

    // تحديث رصيد العميل
    await mydb!.rawUpdate(
      '''
      UPDATE users SET balance = balance + ? WHERE id = ?
    ''',
      [amount, userId],
    );

    // تسجيل عملية الشحن
    await mydb.insert("charges", {
      "userId": userId,
      "amount": amount,
      "date": DateTime.now().toString(),
    });
  }

  // جلب سجل الشحنات مع أسماء العملاء
  Future<List<Map>> getCharges() async {
    Database? mydb = await db;
    return await mydb!.rawQuery('''
      SELECT c.id, u.name as userName, c.amount, c.date
      FROM charges c
      JOIN users u ON c.userId = u.id
      ORDER BY c.id DESC
    ''');
  }

  // مسح عملية شحن واحدة
  Future<void> deleteCharge(int chargeId) async {
    Database? mydb = await db;
    await mydb!.delete("charges", where: "id = ?", whereArgs: [chargeId]);
  }

  // مسح كل عمليات الشحن
  Future<void> deleteAllCharges() async {
    Database? mydb = await db;
    await mydb!.delete("charges");
  }
}
