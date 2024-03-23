import 'dart:convert';

import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sqflite/sqflite.dart';

class TestingInputController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  PlutoGridStateManager? stateManager;

  List<PlutoRow> rows = <PlutoRow>[].obs;
  RxString jsonTesting = ''.obs;

  @override
  void onInit() {
    loadTesting();
    super.onInit();
  }

  // @override
  // void dispose() {
  //   super.dispose();
  // }

  void saveDataTesting(
      BuildContext context, List<Map<String, dynamic>> list) async {
    Database db = await database.db;

    String jsonString = jsonEncode(list);
    await db.transaction((txn) async {
      await txn.delete(TBTESTING);
      await txn.insert(
        TBTESTING,
        {
          'data_testing': jsonString,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      CustomSnackBar.showToast(context, "Berhasil disimpan");
    });
  }

  Future<List<String>> getDBLabel() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> data = await db.query(TBLVAR);

    final List<String> columnNames =
        data.map((row) => row['label_var'].toString()).toList();

    // await db.close();
    return columnNames;
  }

  // Future<List<String>> getDBClass() async {
  //   Database db = await database.db;
  //   final List<Map<String, dynamic>> data = await db.query(TBLCLASS);

  //   final List<String> columnNames =
  //       data.map((row) => row['label_class'].toString()).toList();
  //   return columnNames;
  // }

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

  // List<PlutoColumn> getColumnsValue(List<String> columnNames) {
  //   return columnNames
  //       .map(
  //         (name) => PlutoColumn(
  //           title: 'Value $name',
  //           field: 'value_$name',
  //           type: PlutoColumnType.text(),
  //         ),
  //       )
  //       .toList();
  // }

  // List<PlutoRow> createRowsFromData(List<Map<String, dynamic>> data) {
  //   return data.map((rowData) {
  //     final cells = rowData.map((key, value) {
  //       return MapEntry(key, PlutoCell(value: value));
  //     });
  //     return PlutoRow(cells: cells);
  //   }).toList();
  // }

  List<PlutoRow> getRowsFromData() {
    if (jsonTesting.value.isNotEmpty) {
      List<Map<String, dynamic>> data = [];
      List<dynamic> dataListTesting = jsonDecode(jsonTesting.value);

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

  Future<void> loadTesting() async {
    Database db = await database.db;
    final List<Map<String, dynamic>> maps = await db.query(TBTESTING);
    if (maps.isNotEmpty) {
      jsonTesting.value = maps.first['data_testing'];
    }
  }
}
