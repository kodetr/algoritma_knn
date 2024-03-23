import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class SQLHelper {
  SQLHelper._privateConstructor();
  static SQLHelper instance = SQLHelper._privateConstructor();

  Database? _db;

  String namaDatabases = 'knn.db';

  Future<Database> get db async {
    if (_db == null) {
      _db = await _initDB();
      return _db!;
    } else {
      return _db!;
    }
  }

  Future _initDB() async {
    Directory documentDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentDirectory.path, namaDatabases);

    bool dbExists = await File(path).exists();
    if (!dbExists) {
      ByteData data = await rootBundle.load(join("assets", namaDatabases));
      List<int> bytes =
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
      await File(path).writeAsBytes(bytes, flush: true);
    }

    return await openDatabase(path);
  }

  Future closeDB() async {
    _db = await instance.db;
    _db!.close();
  }
}
