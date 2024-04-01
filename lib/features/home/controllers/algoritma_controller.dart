import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:get/state_manager.dart';
import 'package:sqflite/sqflite.dart';

class AlgoritmaController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  Future<List<Map<String, dynamic>>> readDataHistoryTraining() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLTRAINING);

    if (maps.isNotEmpty) {
      String jsonTraining = maps.first['data_training'];
      List<dynamic> dataListTraining = jsonDecode(jsonTraining);
      return List<Map<String, dynamic>>.from(dataListTraining);
    }

    return [];
  }

  Future<List<Map<String, dynamic>>> readDataHistoryTesting() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLTRAINING);

    if (maps.isNotEmpty) {
      String jsonTesting = maps.first['data_testing'];
      List<dynamic> dataListTesting = jsonDecode(jsonTesting);
      return List<Map<String, dynamic>>.from(dataListTesting);
    }

    return [];
  }

  Future<List<Map<String, dynamic>>> loadTesting() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLTESTING);
    if (maps.isNotEmpty) {
      String jsonTesting = maps.first['data_testing'];
      List<dynamic> dataListTesting = jsonDecode(jsonTesting);
      return List<Map<String, dynamic>>.from(dataListTesting);
    }
    return [];
  }
}
