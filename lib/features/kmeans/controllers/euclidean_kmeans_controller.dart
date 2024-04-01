import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqflite.dart';

class EuclideanKmeansController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  PlutoGridStateManager? stateManager;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  RxString jsonEuclidean = ''.obs;

  @override
  void onInit() {
    loadEuclidean();
    super.onInit();
  }

  // @override
  // void dispose() {
  //   super.dispose();
  // }

  Future<List<String>> getDBEuclidean() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> data = await db.query(TBLKMEANSEUCLIDIAN);

    List<Map<String, dynamic>> decodedData = List<Map<String, dynamic>>.from(
        jsonDecode(data.first['data_euclidian']));

    List<String> keyColum = decodedData.first.keys.toList();
    return keyColum;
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

  List<PlutoRow> getRowsFromData() {
    if (jsonEuclidean.value.isNotEmpty) {
      List<Map<String, dynamic>> data = [];
      List<dynamic> dataListEuclidean = jsonDecode(jsonEuclidean.value);

      for (var element in dataListEuclidean) {
        data.add(element);
      }

      return data.map((rowData) {
        final cells = rowData.map((key, value) {
          return MapEntry(key, PlutoCell(value: value));
        });
        return PlutoRow(cells: cells);
      }).toList();
    } else {
      return [];
    }
  }

  Future<void> loadEuclidean() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLKMEANSEUCLIDIAN);
    if (maps.isNotEmpty) {
      jsonEuclidean.value = maps.first['data_euclidian'];
    }
  }
}
