import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqflite.dart';

class DataAprioriController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  PlutoGridStateManager? stateManager;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  RxString jsonData = ''.obs;

  @override
  void onInit() {
    loadData();
    super.onInit();
  }

  // @override
  // void dispose() {
  //   super.dispose();
  // }

  void saveDataApriori(
      BuildContext context, List<Map<String, dynamic>> data) async {
    Database db = await database.db;

    String jsonString = jsonEncode(data);
    await db.transaction((txn) async {
      await txn.delete(TBLDATAAPRIORI);
      await txn.insert(
        TBLDATAAPRIORI,
        {
          'data_apriori': jsonString,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      CustomSnackBar.showToast(context, "Berhasil disimpan");
    });
  }

  Future<List<String>> getDBLabel() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> data = await db.query(TBLATRIBUT);

    final List<String> columnNames =
        data.map((row) => row['atribut'].toString()).toList();

    // await db.close();
    return columnNames;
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
    if (jsonData.value.isNotEmpty) {
      List<Map<String, dynamic>> data = [];
      List<dynamic> dataList = jsonDecode(jsonData.value);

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

  Future<void> loadData() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBLDATAAPRIORI);
    if (maps.isNotEmpty) {
      jsonData.value = maps.first['data_apriori'];
      print(jsonData.value);
    }
  }
}
