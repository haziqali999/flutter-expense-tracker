import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {

  DbHelper._();

  static final DbHelper instance = DbHelper._();

  static const String TABLE = "expense";

  static const String ID = "id";
  static const String TITLE = "title";
  static const String AMOUNT = "amount";
  static const String CATEGORY = "category";

  Database? db;

  Future<Database> getDB() async {

    if(db != null) return db!;

    db = await openDB();
    return db!;
  }

  Future<Database> openDB() async {

    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path,"expense.db");

    return await openDatabase(
        path,

        version: 1,

        onCreate:(db,version){

          db.execute(
              "CREATE TABLE $TABLE("
                  "$ID INTEGER PRIMARY KEY AUTOINCREMENT,"
                  "$TITLE TEXT,"
                  "$AMOUNT INTEGER,"
                  "$CATEGORY TEXT)"
          );
        }
    );
  }

  Future<bool> addExpense(
      String title,
      int amount,
      String category
      ) async {

    var db = await getDB();

    int rows = await db.insert(TABLE,{
      TITLE:title,
      AMOUNT:amount,
      CATEGORY:category
    });

    return rows>0;
  }

  Future<List<Map<String,dynamic>>> getExpenses() async {

    var db = await getDB();

    return await db.query(TABLE);
  }

  Future<bool> deleteExpense(int id) async {

    var db = await getDB();

    int rows = await db.delete(
        TABLE,
        where:"$ID=$id"
    );

    return rows>0;
  }
}