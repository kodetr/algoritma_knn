import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqflite.dart';

class ProbabilitasClassController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  PlutoGridStateManager? stateManager;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  RxString jsonTraning = ''.obs;

  @override
  void onInit() {
    loadTraining();
    super.onInit();
  }

  Future<List<String>> getDBProbabilitasClass() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> data =
        await db.query(TBLPROBABILITASCLASS);

    List<Map<String, dynamic>> decodedData =
        List<Map<String, dynamic>>.from(jsonDecode(data.first['data_class']));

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
    if (jsonTraning.value.isNotEmpty) {
      List<Map<String, dynamic>> data = [];
      List<dynamic> dataListTesting = jsonDecode(jsonTraning.value);

      for (var element in dataListTesting) {
        // print(element.keys.elementAt(1));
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

  Future<void> loadTraining() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps =
        await db.query(TBLPROBABILITASCLASS);
    if (maps.isNotEmpty) {
      jsonTraning.value = maps.first['data_class'];
    }
  }
}
