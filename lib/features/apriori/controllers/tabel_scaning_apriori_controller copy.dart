import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqlite_api.dart';

class TabelScaningAprioriController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  PlutoGridStateManager? stateManager;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  RxString jsonData = ''.obs;

  @override
  void onInit() async {
    await loadData();
    super.onInit();
  }

  List<String> getDBLabel() {
    List<String> data = [];
    if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 1) {
      data = ['Item1'];
    } else if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 2) {
      data = ['Item1', 'Item2'];
    } else if (int.parse(CacheManager.loadDataKNNJUMLAHK().toString()) == 3) {
      data = ['Item1', 'Item2', 'Item3'];
    }
    data.add(CacheManager.loadDataAtribut()![0]);

    return data;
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

  Future<List<PlutoRow>> getRowsFromData() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLSCANING);
    List<Map<String, dynamic>> data = [];
    List<dynamic> dataList = jsonDecode(maps.first['data_scanig']);
    // if (dataList.isNotEmpty) {
    for (var element in dataList) {
      // print(element.keys.elementAt(1));
      data.add(element);
    }
    return data.map((rowData) {
      final cells = rowData.map((key, value) {
        return MapEntry(key, PlutoCell(value: value));
      });
      return PlutoRow(cells: cells);
    }).toList();
    // }
  }

  Future<void> loadData() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLSCANING);
    if (maps.isNotEmpty) {
      jsonData.value = maps.first['data_scanig'];
      // print(jsonData.value);
    }
  }
}
