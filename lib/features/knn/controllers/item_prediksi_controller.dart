import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqflite.dart';

class ItemPrediksiController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  PlutoGridStateManager? stateManager;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  RxString jsonprediski = ''.obs;
  List<dynamic> jsonEuclidian = [];
  List<dynamic> resultListPrediksi = [];

  @override
  void onInit() {
    loadPrediksi();
    resultLoadPrediksi();
    super.onInit();
  }

  List readDataTesting() {
    final List<Map<String, dynamic>> maps = CacheManager.loadTestingItem();
    List<dynamic> dataListall = [];
    if (maps.isNotEmpty) {
      for (var element in maps) {
        dataListall.add(element);
      }
    }

    return dataListall;
  }

  Future<List<String>> getDBLabel() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> data = await db.query(TBLVAR);

    final List<String> columnNames =
        data.map((row) => row['label_var'].toString()).toList();
    columnNames.remove('No');
    columnNames.remove('class');
    // await db.close();
    return columnNames;
  }

  List<PlutoRow> getRowsFromData() {
    if (jsonprediski.value.isNotEmpty) {
      List<Map<String, dynamic>> data = [];
      List<dynamic> dataList = jsonDecode(jsonprediski.value);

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
    } else {
      return [];
    }
  }

  List<PlutoColumn> getColumnsLabel(List<String> columnNames) {
    return columnNames
        .map(
          (name) => PlutoColumn(
            enableEditingMode: false,
            title: name,
            field: name,
            type: PlutoColumnType.text(),
          ),
        )
        .toList();
  }

  Future<void> loadPrediksi() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLEUCLIDIAN);
    if (maps.isNotEmpty) {
      jsonprediski.value = maps.first['data_euclidian'];
    }
  }

  Future<void> resultLoadPrediksi() async {
    Database db = await database.db;
    try {
      final List<Map<String, dynamic>> maps = await db.query(TBLEUCLIDIAN);
      jsonEuclidian = jsonDecode(maps.first['data_euclidian'])
          .sublist(0, int.parse(CacheManager.loadDataKNNJUMLAHK().toString()));

      // print(classCount());
      resultListPrediksi.clear();
      classCount().forEach((key, value) {
        double hasil =
            (value / int.parse(CacheManager.loadDataKNNJUMLAHK().toString())) *
                100;

        resultListPrediksi
            .add('Kelas "$key" jumlah "$value" dengan : "${hasil.round()}%"');
      });
    } catch (e) {
      print("Nilai K melebihi data training");
    }
  }

  Map<String, int> classCount() {
    if (jsonEuclidian.isNotEmpty) {
      Map<String, int> classCounts = {};
      for (var neighbor in jsonEuclidian) {
        classCounts[neighbor['class']] =
            (classCounts[neighbor['class']] ?? 0) + 1;
      }
      return classCounts;
    }
    return {};
  }

  String resultPrediksi() {
    var predictedClass = classCount()
        .keys
        .reduce((a, b) => classCount()[a]! > classCount()[b]! ? a : b);

    return predictedClass;
  }
}
