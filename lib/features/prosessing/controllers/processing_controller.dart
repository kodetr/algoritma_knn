import 'dart:convert';

import 'package:algoritma_knn/features/prosessing/models/data.dart';
import 'package:algoritma_knn/features/prosessing/models/processing.dart';
import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:get/state_manager.dart';
import 'package:sqflite/sqflite.dart';

class ProcessingController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  @override
  void onInit() {
    getAllData();
    getAllDataProcessing();
    super.onInit();
  }

  Future<List<Processing>> getAllDataProcessing() async {
    Database db = await database.db;
    var result = await db.query(TBLPROCESSING);
    List<Processing> list = result.isNotEmpty
        ? result.map((c) => Processing.fromMap(c)).toList()
        : [];
    return list;
  }

  Future<List<Data>> getAllData() async {
    Database db = await database.db;
    var result = await db.query(TBLDATA);
    List<Data> list =
        result.isNotEmpty ? result.map((c) => Data.fromMap(c)).toList() : [];
    return list;
  }

  Future<List<Map<String, dynamic>>> readDataHistoryTraining() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBTRAINING);

    if (maps.isNotEmpty) {
      String jsonTraining = maps.first['data_training'];
      List<dynamic> dataListTraining = jsonDecode(jsonTraining);
      return List<Map<String, dynamic>>.from(dataListTraining);
    }

    return [];
  }

  Future<List<Map<String, dynamic>>> readDataHistoryTesting() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBTRAINING);

    if (maps.isNotEmpty) {
      String jsonTesting = maps.first['data_testing'];
      List<dynamic> dataListTesting = jsonDecode(jsonTesting);
      return List<Map<String, dynamic>>.from(dataListTesting);
    }

    return [];
  }
}
