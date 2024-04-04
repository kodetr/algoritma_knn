import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqflite.dart';

class TabelKmeansController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  PlutoGridStateManager? stateManager;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  RxString jsonTabel = ''.obs;

  @override
  void onInit() {
    loadTabelKmeans();
    super.onInit();
  }

  Future<List<String>> getDBKMEANS() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> data = await db.query(TBLDATAKMEANS);
    List<Map<String, dynamic>> columnNames =
        List<Map<String, dynamic>>.from(jsonDecode(data.first['data_label']));

    List<String> keys =
        columnNames.isNotEmpty ? columnNames.first.keys.toList() : [];

    return keys;
  }

  List<PlutoColumn> getColumnsLabels(List<String> columnNames) {
    return columnNames
        .map(
          (name) => PlutoColumn(
            title: name,
            field: name,
            type: PlutoColumnType.text(),
          ),
        )
        .toList();
  }

  Future<void> loadTabelKmeans() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps =
        await db.query(TBLDATAKMEANSPROCESSING);
    if (maps.isNotEmpty) {
      jsonTabel.value = maps.first['data_label'];
    }
  }
}
